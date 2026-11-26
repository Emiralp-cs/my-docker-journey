# 13 - Docker Compose

Birden fazla container'ı tek bir dosyayla tanımlayıp tek komutla başlatmak. Önceki bölümlerde uzun `docker run` komutlarıyla yaptığımız her şey (port, volume, ağ, ortam değişkeni, healthcheck, kaynak sınırı) burada bir YAML dosyasında.

## Ne yapıyor?

İki servis var:

- **saat**: Alpine container'ı, birkaç saniyede bir saati paylaşılan bir volume'deki dosyaya yazar.
- **web**: Nginx, aynı volume'deki dosyayı yayınlar. Sayfa, saati her saniye okuyup ekranda gösterir.

```
 saat (Alpine) --yazar--> [ saat-verisi volume ] --okur--> web (Nginx) --:8080--> tarayıcı
```

## Dosyalar

- [`compose.yaml`](compose.yaml): İki servisin tanımı
- [`site/index.html`](site/index.html): Saati gösteren sayfa

## Komutlar

```bash
cd 13-compose
docker compose up -d
```

Tarayıcıda **http://localhost:8080**: saat birkaç saniyede bir ilerler.

```bash
docker compose ps              # servisler ve durumları
docker compose logs -f         # bütün servislerin logları
docker compose logs web        # sadece birinin
docker compose exec saat sh    # bir servisin içine gir
docker compose down            # durdur ve sil (volume kalır)
docker compose down -v         # volume'ü de sil
```

```
SERVICE   STATUS                    PORTS
saat      Up 10 seconds
web       Up 10 seconds (healthy)   0.0.0.0:8080->80/tcp
```

## compose.yaml'da neler var?

| compose.yaml | Karşılığı | Bölüm |
|---|---|---|
| `image: nginx:1.30-alpine` | `docker run nginx:1.30-alpine` | [01](../01-container-temelleri/) |
| `ports: ["8080:80"]` | `-p 8080:80` | [03](../03-statik-web-sitesi/) |
| `./site/index.html:...:ro` | Bind mount, `-v` | [03](../03-statik-web-sitesi/) |
| `saat-verisi:/veri` | Volume, `-v` | [04](../04-volume/) |
| `networks: [journey-agi]` | `docker network create`, `--network` | [05](../05-ag/) |
| `environment: ARALIK: ...` | `-e ARALIK=...` | [06](../06-ortam-degiskenleri/) |
| `command: [...]` | İmaj adından sonra yazılan komut (CMD) | [07](../07-cmd-ve-entrypoint/) |
| `healthcheck:` | `--health-cmd` | [09](../09-healthcheck/) |
| `mem_limit`, `cpus` | `--memory`, `--cpus` | [11](../11-kaynak-sinirlari/) |
| `restart: unless-stopped` | `--restart unless-stopped` | |

Bunlara ek olarak:

- **`depends_on`**: `web`, `saat`'ten sonra başlatılır.
- **`init: true`**: Container'ın içinde küçük bir başlangıç süreci çalışır ve durdurma sinyalini betiğe iletir. Bu olmadan betik sinyali duymaz ve Docker 10 saniye bekleyip zorla kapatır. Denemede `docker compose stop saat` `init` olmadan 10 saniye, `init: true` ile anında bitti.
- **`name: compose-saati`**: Projenin adı. Compose oluşturduğu her şeyin başına bu adı koyar: `compose-saati_journey-agi` ağı, `compose-saati_saat-verisi` volume'ü gibi.
- **Paylaşılan volume**: Aynı volume iki servise bağlı. `saat` yazıyor, `web` sadece okuyor (`:ro`). Nginx'in içinden yazmaya çalışınca `Read-only file system` hatası alınır.

## Ortam değişkeniyle ayar değiştirmek

`compose.yaml`'daki `${ARALIK:-5}`, "`ARALIK` tanımlıysa onu, değilse 5'i kullan" demek:

```bash
ARALIK=2 docker compose up -d     # saat her 2 saniyede güncellenir
```

Aynı değer, `compose.yaml`'ın yanındaki bir `.env` dosyasına `ARALIK=2` yazılarak da verilebilir. Compose bu dosyayı kendisi okur.

## `docker run` ile karşılaştırma

Aynı kurulumu Compose olmadan yapmak için şu komutları sırayla yazmak gerekirdi:

```bash
docker network create journey-agi
docker volume create saat-verisi
docker run -d --name saat --network journey-agi -v saat-verisi:/veri \
  -e ARALIK=5 --memory 32m --cpus 0.25 --init --restart unless-stopped \
  alpine:3.24 sh -c 'while true; do date "+%H:%M:%S" > /veri/saat.txt; sleep $ARALIK; done'
docker run -d --name web --network journey-agi -p 8080:80 \
  -v "$(pwd)/site/index.html":/usr/share/nginx/html/index.html:ro \
  -v saat-verisi:/usr/share/nginx/html/saat:ro \
  --memory 64m --restart unless-stopped nginx:1.30-alpine
```

Compose ile hepsi tek dosyada duruyor, `up` ve `down` ile yönetiliyor ve GitHub'da saklanabiliyor.

## Dene

1. `compose.yaml`'a üçüncü bir servis ekle: `alpine:3.24` imajından, her 3 saniyede bir `wget -q -O - http://web/saat/saat.txt` çalıştırıp sonucu yazan bir "izleyici". `docker compose logs -f izleyici` ile saatin aktığını gör. (İpucu: aynı ağda olduğu için `web` adıyla ulaşabilir.)
2. `docker compose down` ve tekrar `up` yap: saat dosyası kaldı mı? Sonra `down -v` ile dene.

---

Önceki: [12 - Docker Hub](../12-docker-hub/) · [Ana sayfa](../README.md)
