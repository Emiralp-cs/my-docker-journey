# 🐳 My Docker Journey

Docker öğrenirken hazırladığım, konu konu ilerleyen küçük ve uygulamalı örnekler (notlar yapay zeka yardımıyla düzenlendi). Udemy'deki **A'dan Z'ye Docker** kursunu bitirdikten sonra konuları kendi örneklerimle tekrar ettim ve not aldım. Özgür Öztürk hocama çok teşekkürler.

Her klasör tek bir konuya odaklanıyor: birkaç satırlık dosyalar, çalıştırılacak komutlar, gerçek çıktılar ve sonunda kendi başına deneyebileceğin küçük alıştırmalar. Programlama bilgisi gerekmiyor. Örneklerde sadece Alpine ve Nginx imajları, birkaç satır shell betiği ve HTML var.

## 📚 Konular

| # | Konu | Ne öğreniliyor? |
|---|---|---|
| 01 | [Container Temelleri](01-container-temelleri/) | `run`, `ps`, `logs`, `exec`, `stop`, `rm`, imajlar ve temizlik |
| 02 | [İlk Dockerfile](02-ilk-dockerfile/) | `FROM`, `COPY`, `RUN`, `CMD`, katmanlar ve önbellek |
| 03 | [Statik Web Sitesi](03-statik-web-sitesi/) | Nginx, port yayınlama (`-p`), bind mount |
| 04 | [Volume](04-volume/) | Verinin container silinince kalması |
| 05 | [Ağ](05-ag/) | Kendi ağını oluşturmak, container'ların birbirini isimle bulması |
| 06 | [Ortam Değişkenleri](06-ortam-degiskenleri/) | `ENV`, `-e`, `--env-file` |
| 07 | [CMD ve ENTRYPOINT](07-cmd-ve-entrypoint/) | İkisinin farkı, shell ve exec biçimi |
| 08 | [ARG ve LABEL](08-arg-ve-label/) | Build sırasında değer vermek, imaj etiketleri |
| 09 | [Healthcheck](09-healthcheck/) | Uygulamanın gerçekten çalışıp çalışmadığını kontrol etmek |
| 10 | [Multi-stage](10-multi-stage/) | Derleme ve çalıştırmayı ayırmak: 1 GB'tan 1 MB'a |
| 11 | [Kaynak Sınırları](11-kaynak-sinirlari/) | `--memory`, `--cpus`, `docker stats` |
| 12 | [Docker Hub](12-docker-hub/) | `tag`, `login`, `push`, `pull` |
| 13 | [Docker Compose](13-compose/) | Hepsini tek dosyada birleştirmek |

Sırayla gitmek en kolayı: her bölüm bir öncekinin üzerine kuruluyor.

## 🚀 Başlamak için

Gereken tek şey Docker. Mac ve Windows'ta [Docker Desktop](https://www.docker.com/products/docker-desktop/), Linux'ta Docker Engine.

```bash
git clone https://github.com/Emiralp-cs/my-docker-journey.git
cd my-docker-journey/01-container-temelleri
```

Her klasördeki README'yi aç ve komutları kendi terminalinde çalıştır. Okumak yerine yazmak çok daha kalıcı.

Kullanılan imajlar:

| İmaj | Nerede? |
|---|---|
| `alpine:3.24` | Çoğu örnekte. Sadece birkaç MB'lık küçük bir Linux |
| `nginx:1.30-alpine` | Web sayfası örneklerinde |
| `gcc:16` | Sadece multi-stage örneğinde, derleme için |

## ✅ Otomatik test

Her push'ta [GitHub Actions](.github/workflows/ci.yml) bütün örnekleri sıfırdan derleyip çalıştırır ve beklenen sonucu verip vermediklerini kontrol eder. Multi-stage örneğindeki iki imajın boyutunu da çalışmanın özet sayfasına yazar.

## 📄 Lisans

[CC0 1.0](LICENSE): İzin almadan, kaynak göstermeden istediğin gibi kullanabilirsin.
