import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/app/tema.dart';

/// N7: teks harus terbaca (gelap di atas latar terang) dan lebih besar dari bawaan.
void main() {
  test('tema: teks gelap di latar terang dan ukuran diperbesar', () {
    final t = buatTema();
    for (final gaya in [t.textTheme.headlineMedium, t.textTheme.titleLarge, t.textTheme.bodyLarge, t.textTheme.bodyMedium]) {
      expect(gaya!.fontSize, isNotNull);
      expect(gaya.color!.computeLuminance(), lessThan(0.2));
    }
    expect(t.textTheme.bodyLarge!.fontSize, greaterThan(16));
    expect(t.chipTheme.labelStyle!.color!.computeLuminance(), lessThan(0.2));
    expect(t.colorScheme.surface.computeLuminance(), greaterThan(0.8));
  });
}
