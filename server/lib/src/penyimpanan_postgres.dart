import 'package:nusarempah_protokol/protokol.dart';
import 'package:postgres/postgres.dart';

import 'penyimpanan.dart';

/// Skema basis data. Dijalankan saat server mulai (idempoten).
///
/// `rekaman` menyimpan versi terkini setiap entitas, `riwayat_rekaman`
/// menyimpan setiap versi yang pernah diterima (jejak audit server, N3).
const skemaPostgres = [
  'CREATE SEQUENCE IF NOT EXISTS rekaman_seq',
  '''CREATE TABLE IF NOT EXISTS rekaman (
       entitas TEXT NOT NULL,
       id TEXT NOT NULL,
       data JSONB NOT NULL,
       kecamatan TEXT NOT NULL,
       diubah_pada TIMESTAMPTZ NOT NULL,
       diubah_oleh TEXT NOT NULL,
       peran TEXT NOT NULL,
       seq BIGINT NOT NULL UNIQUE,
       diterima_server TIMESTAMPTZ NOT NULL,
       PRIMARY KEY (entitas, id))''',
  'CREATE INDEX IF NOT EXISTS rekaman_kecamatan_seq ON rekaman (kecamatan, seq)',
  '''CREATE TABLE IF NOT EXISTS riwayat_rekaman (
       seq BIGINT PRIMARY KEY,
       entitas TEXT NOT NULL,
       id TEXT NOT NULL,
       data JSONB NOT NULL,
       kecamatan TEXT NOT NULL,
       diubah_pada TIMESTAMPTZ NOT NULL,
       diubah_oleh TEXT NOT NULL,
       peran TEXT NOT NULL,
       diterima_server TIMESTAMPTZ NOT NULL)''',
  '''CREATE TABLE IF NOT EXISTS konflik (
       id BIGSERIAL PRIMARY KEY,
       kalah JSONB NOT NULL,
       pemenang JSONB NOT NULL,
       pada TIMESTAMPTZ NOT NULL DEFAULT now())''',
  '''CREATE TABLE IF NOT EXISTS pengguna (
       id TEXT PRIMARY KEY,
       kode TEXT NOT NULL UNIQUE,
       nama TEXT NOT NULL,
       peran TEXT NOT NULL,
       kecamatan TEXT NOT NULL,
       hash_sandi TEXT NOT NULL,
       aktif BOOLEAN NOT NULL DEFAULT TRUE,
       gagal_beruntun INT NOT NULL DEFAULT 0,
       terkunci_sampai TIMESTAMPTZ)''',
  '''CREATE TABLE IF NOT EXISTS foto (
       id TEXT PRIMARY KEY,
       isi BYTEA NOT NULL,
       diunggah TIMESTAMPTZ NOT NULL DEFAULT now())''',
];

/// Penyimpanan produksi di PostgreSQL (Soal 8f: open source, basis data standar).
class PenyimpananPostgres implements Penyimpanan {
  PenyimpananPostgres._(this._pool);

  final Pool<void> _pool;

  /// [url] berformat `postgres://user:sandi@host:port/db`. Dibaca dari
  /// variabel lingkungan, tidak ditulis di kode.
  static Future<PenyimpananPostgres> buka(String url, {bool ssl = true}) async {
    final u = Uri.parse(url);
    final info = u.userInfo.split(':');
    final pool = Pool<void>.withEndpoints(
      [
        Endpoint(
          host: u.host,
          port: u.hasPort ? u.port : 5432,
          database: u.pathSegments.first,
          username: Uri.decodeComponent(info.first),
          password: info.length > 1 ? Uri.decodeComponent(info[1]) : null,
        ),
      ],
      settings: PoolSettings(maxConnectionCount: 8, sslMode: ssl ? SslMode.require : SslMode.disable),
    );
    for (final perintah in skemaPostgres) {
      await pool.execute(perintah);
    }
    return PenyimpananPostgres._(pool);
  }

  static Rekaman _rekaman(Map<String, dynamic> m) => Rekaman(
        entitas: m['entitas'] as String,
        id: m['id'] as String,
        data: Map<String, Object?>.from(m['data'] as Map),
        kecamatan: m['kecamatan'] as String,
        diubahPada: (m['diubah_pada'] as DateTime).toUtc(),
        diubahOleh: m['diubah_oleh'] as String,
        peran: Peran.dariKode(m['peran'] as String),
        seq: (m['seq'] as num).toInt(),
        diterimaServer: (m['diterima_server'] as DateTime).toUtc(),
      );

  @override
  Future<T> transaksi<T>(Future<T> Function(SesiPenyimpanan s) kerja) => _pool.runTx((tx) async {
        // Penulisan diserialkan supaya urutan seq sama dengan urutan commit.
        await tx.execute('SELECT pg_advisory_xact_lock(7301)');
        return kerja(_SesiPostgres(tx));
      });

  @override
  Future<List<Rekaman>> tarik({required int sejak, String? kecamatan, int batas = 500, Set<String> kecuali = const {}}) async {
    final hasil = await _pool.execute(
      Sql.named('''SELECT * FROM rekaman WHERE seq > @sejak
          AND (@kec::text IS NULL OR kecamatan IN (@kec::text, @semua::text))
          AND NOT (entitas = ANY(@kecuali::text[]))
          ORDER BY seq LIMIT @batas'''),
      parameters: {'sejak': sejak, 'kec': kecamatan, 'semua': kecamatanSemua, 'kecuali': kecuali.toList(), 'batas': batas},
    );
    return hasil.map((r) => _rekaman(r.toColumnMap())).toList();
  }

  @override
  Future<List<Rekaman>> semua(String entitas, {String? kecamatan}) async {
    final hasil = await _pool.execute(
      Sql.named('SELECT * FROM rekaman WHERE entitas = @e AND (@k::text IS NULL OR kecamatan = @k::text) ORDER BY seq'),
      parameters: {'e': entitas, 'k': kecamatan},
    );
    return hasil.map((r) => _rekaman(r.toColumnMap())).toList();
  }

  @override
  Future<List<Map<String, Object?>>> daftarKonflik() async {
    final hasil = await _pool.execute('SELECT kalah, pemenang, pada FROM konflik ORDER BY id');
    return hasil.map((r) => Map<String, Object?>.from(r.toColumnMap())).toList();
  }

  static Pengguna _pengguna(Map<String, dynamic> m) => Pengguna(
        id: m['id'] as String,
        kode: m['kode'] as String,
        nama: m['nama'] as String,
        peran: Peran.dariKode(m['peran'] as String),
        kecamatan: m['kecamatan'] as String,
        hashSandi: m['hash_sandi'] as String,
        aktif: m['aktif'] as bool,
        gagalBeruntun: m['gagal_beruntun'] as int,
        terkunciSampai: (m['terkunci_sampai'] as DateTime?)?.toUtc(),
      );

  @override
  Future<Pengguna?> penggunaDariKode(String kode) async {
    final h = await _pool.execute(Sql.named('SELECT * FROM pengguna WHERE kode = @k'), parameters: {'k': kode});
    return h.isEmpty ? null : _pengguna(h.first.toColumnMap());
  }

  @override
  Future<List<Pengguna>> semuaPengguna() async =>
      (await _pool.execute('SELECT * FROM pengguna ORDER BY kode')).map((r) => _pengguna(r.toColumnMap())).toList();

  @override
  Future<void> simpanPengguna(Pengguna p) async {
    await _pool.execute(
      Sql.named('''INSERT INTO pengguna (id, kode, nama, peran, kecamatan, hash_sandi, aktif, gagal_beruntun, terkunci_sampai)
        VALUES (@id, @kode, @nama, @peran, @kec, @hash, @aktif, @gagal, @kunci)
        ON CONFLICT (id) DO UPDATE SET kode = EXCLUDED.kode, nama = EXCLUDED.nama, peran = EXCLUDED.peran,
          kecamatan = EXCLUDED.kecamatan, hash_sandi = EXCLUDED.hash_sandi, aktif = EXCLUDED.aktif,
          gagal_beruntun = EXCLUDED.gagal_beruntun, terkunci_sampai = EXCLUDED.terkunci_sampai'''),
      parameters: {
        'id': p.id,
        'kode': p.kode,
        'nama': p.nama,
        'peran': p.peran.kode,
        'kec': p.kecamatan,
        'hash': p.hashSandi,
        'aktif': p.aktif,
        'gagal': p.gagalBeruntun,
        'kunci': TypedValue(Type.timestampTz, p.terkunciSampai),
      },
    );
  }

  @override
  Future<void> simpanFoto(String id, List<int> isi) async {
    await _pool.execute(
      Sql.named('INSERT INTO foto (id, isi) VALUES (@id, @isi) ON CONFLICT (id) DO NOTHING'),
      parameters: {'id': id, 'isi': TypedValue(Type.byteArray, isi)},
    );
  }

  @override
  Future<List<int>?> ambilFoto(String id) async {
    final h = await _pool.execute(Sql.named('SELECT isi FROM foto WHERE id = @id'), parameters: {'id': id});
    return h.isEmpty ? null : h.first.toColumnMap()['isi'] as List<int>;
  }

  /// Mengosongkan semua tabel. Hanya untuk pengujian dan reset demo.
  Future<void> kosongkanUntukUji() async {
    await _pool.execute('TRUNCATE rekaman, riwayat_rekaman, konflik, pengguna, foto');
    await _pool.execute('ALTER SEQUENCE rekaman_seq RESTART WITH 1');
  }

  @override
  Future<void> tutup() => _pool.close();
}

class _SesiPostgres implements SesiPenyimpanan {
  _SesiPostgres(this._tx);
  final TxSession _tx;

  @override
  Future<Rekaman?> ambil(String entitas, String id) async {
    final h = await _tx.execute(Sql.named('SELECT * FROM rekaman WHERE entitas = @e AND id = @id'),
        parameters: {'e': entitas, 'id': id});
    return h.isEmpty ? null : PenyimpananPostgres._rekaman(h.first.toColumnMap());
  }

  @override
  Future<Rekaman> simpan(Rekaman r, {DateTime? diterimaPada}) async {
    final h = await _tx.execute(
      Sql.named('''INSERT INTO rekaman (entitas, id, data, kecamatan, diubah_pada, diubah_oleh, peran, seq, diterima_server)
        VALUES (@e, @id, @data, @kec, @pada, @oleh, @peran, nextval('rekaman_seq'), COALESCE(@terima, now()))
        ON CONFLICT (entitas, id) DO UPDATE SET data = EXCLUDED.data, kecamatan = EXCLUDED.kecamatan,
          diubah_pada = EXCLUDED.diubah_pada, diubah_oleh = EXCLUDED.diubah_oleh, peran = EXCLUDED.peran,
          seq = EXCLUDED.seq, diterima_server = EXCLUDED.diterima_server
        RETURNING *'''),
      parameters: {
        'e': r.entitas,
        'id': r.id,
        'data': TypedValue(Type.jsonb, r.data),
        'kec': r.kecamatan,
        'pada': TypedValue(Type.timestampTz, r.diubahPada),
        'oleh': r.diubahOleh,
        'peran': r.peran.kode,
        'terima': TypedValue(Type.timestampTz, diterimaPada),
      },
    );
    final hasil = PenyimpananPostgres._rekaman(h.first.toColumnMap());
    await _tx.execute(
      Sql.named('''INSERT INTO riwayat_rekaman (seq, entitas, id, data, kecamatan, diubah_pada, diubah_oleh, peran, diterima_server)
        SELECT seq, entitas, id, data, kecamatan, diubah_pada, diubah_oleh, peran, diterima_server
        FROM rekaman WHERE entitas = @e AND id = @id'''),
      parameters: {'e': r.entitas, 'id': r.id},
    );
    return hasil;
  }

  @override
  Future<void> catatKonflik({required Rekaman kalah, required Rekaman pemenang}) async {
    await _tx.execute(Sql.named('INSERT INTO konflik (kalah, pemenang) VALUES (@k, @p)'), parameters: {
      'k': TypedValue(Type.jsonb, kalah.toJson()),
      'p': TypedValue(Type.jsonb, pemenang.toJson()),
    });
  }
}
