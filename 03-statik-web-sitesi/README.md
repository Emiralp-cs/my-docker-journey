# 03 - Statik Web Sitesi

Nginx ile bir web sayfası yayınlamak, portu dışarıya açmak ve dosyaları container'a iki farklı yolla vermek.

## Dosyalar

- [`site/index.html`](site/index.html): Basit bir sayfa
- [`Dockerfile`](Dockerfile): Sayfayı Nginx imajının içine kopyalar

## Yol 1: Dosyaları imajın içine koymak

```bash
cd 03-statik-web-sitesi
docker build -t benim-sitem:1.0 .
docker run -d --name site -p 8080:80 benim-sitem:1.0
```

Tarayıcıda **http://localhost:8080** adresini aç.

`-p 8080:80`, bilgisayarının 8080 portuna gelen istekleri container'ın 80 portuna yönlendirir. Sol taraf senin bilgisayarın, sağ taraf container. `-p` olmadan container çalışır ama tarayıcıdan ulaşamazsın.

Dockerfile'daki `EXPOSE 80` portu açmaz, sadece "bu container 80'i dinliyor" diye not düşer. Portu açan `docker run -p`'dir.

Sayfayı değiştirirsen değişikliği görmek için imajı yeniden oluşturman gerekir, çünkü dosya imajın içine kopyalandı. Bu yol bir uygulamayı paketleyip başka bir yere göndermek içindir.

```bash
docker rm -f site
```

## Yol 2: Klasörü container'a bağlamak (bind mount)

Geliştirme sırasında her değişiklikte imaj oluşturmak yorucudur. Bunun yerine bilgisayarındaki klasörü container'a bağlayabilirsin:

```bash
docker run -d --name canli -p 8080:80 \
  -v "$(pwd)/site":/usr/share/nginx/html:ro \
  nginx:1.30-alpine
```

Şimdi `site/index.html`'i bir editörde değiştirip tarayıcıyı yenile. Değişiklik anında görünür, imaj oluşturmaya gerek yok. Container ve bilgisayarın aynı klasörü görüyor.

Sondaki `:ro` (read-only), container'ın bu klasöre yazmasını engeller. Container içinden dosya oluşturmaya çalışınca:

```
cannot create /usr/share/nginx/html/x.html: Read-only file system
```

```bash
docker rm -f canli
```

| | İmaja kopyalamak (`COPY`) | Bind mount (`-v klasör:yol`) |
|---|---|---|
| Değişiklik görünür mü? | Yeniden build gerekir | Anında |
| İmaj başka bilgisayarda çalışır mı? | Evet, dosyalar içinde | Hayır, klasör o bilgisayarda |
| Ne zaman? | Uygulamayı paketlemek | Geliştirme yaparken |

## Dene

1. Sayfayı `8090` portundan yayınla.
2. Aynı imajdan iki container'ı farklı portlarla (8080 ve 8081) aynı anda çalıştır.
3. Bind mount ile çalışırken `site/` klasörüne `hakkinda.html` ekle ve http://localhost:8080/hakkinda.html adresinden aç.

---

Önceki: [02 - İlk Dockerfile](../02-ilk-dockerfile/) · Sonraki: [04 - Volume](../04-volume/)
