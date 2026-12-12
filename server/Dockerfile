# Server NusaRempah. Build dari akar repositori (butuh packages/protokol):
#   docker build -f server/Dockerfile -t nusarempah-server .
FROM dart:3.11 AS build
WORKDIR /app
COPY packages/protokol/pubspec.yaml packages/protokol/
COPY server/pubspec.yaml server/
RUN cd server && dart pub get
COPY packages/protokol packages/protokol
COPY server server
RUN cd server && dart pub get --offline && dart compile exe bin/server.dart -o /app/nusarempah-server

FROM scratch
COPY --from=build /runtime/ /
COPY --from=build /app/nusarempah-server /app/nusarempah-server
COPY --from=build /app/server/acuan.contoh.json /app/acuan.contoh.json
WORKDIR /app
EXPOSE 8080
# Rahasia (NR_TOKEN_SECRET, DATABASE_URL, NR_DEMO_PIN) diberikan lewat
# variabel lingkungan layanan hosting, tidak pernah ditulis di image.
CMD ["/app/nusarempah-server"]
