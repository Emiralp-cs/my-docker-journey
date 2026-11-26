# 12 - Docker Hub

Kendi oluşturduğun imajı Docker Hub'a göndermek. Böylece başka bir bilgisayarda (veya bir sunucuda) tek komutla indirip çalıştırabilirsin.

Bunun için [hub.docker.com](https://hub.docker.com) adresinden ücretsiz bir hesap gerekiyor. Aşağıda `KULLANICI_ADIN` yazan her yere kendi Docker Hub kullanıcı adını yaz.

## 1. Giriş yap

```bash
docker login
```

Komut ya tarayıcıda onaylaman için bir kod gösterir ya da kullanıcı adı ve şifre ister. Şifre yerine Docker Hub'da **Account settings → Personal access tokens** bölümünden oluşturacağın bir erişim anahtarı (token) kullanmak daha güvenlidir.

## 2. İmajı etiketle

Docker Hub'a gönderilecek imajın adı `kullanıcı-adı/imaj-adı:etiket` biçiminde olmalı. [02](../02-ilk-dockerfile/)'de oluşturduğumuz imaja yeni bir ad verelim:

```bash
docker tag merhaba:1.0 KULLANICI_ADIN/merhaba:1.0
docker tag merhaba:1.0 KULLANICI_ADIN/merhaba:latest
docker images | grep merhaba
```

`docker tag` imajı kopyalamaz, aynı imaja ikinci bir ad verir. `docker images` çıktısında üçünün de `IMAGE ID`'si aynıdır.

## 3. Gönder

```bash
docker push KULLANICI_ADIN/merhaba:1.0
docker push KULLANICI_ADIN/merhaba:latest
```

Docker Hub'da `merhaba` adında bir repo yoksa ilk push'ta otomatik oluşturulur ve herkese açık (public) olur. Hub'daki repo sayfanda iki etiketi de görebilirsin.

İkinci push hızlı biter: katmanlar zaten yüklendiği için Docker sadece "bu katman zaten var" der (`Layer already exists`).

## 4. Başka bir yerde kullan

Kendi bilgisayarındaki kopyaları silip imajı Docker Hub'dan çalıştıralım:

```bash
docker rmi KULLANICI_ADIN/merhaba:1.0 KULLANICI_ADIN/merhaba:latest merhaba:1.0
docker run --rm KULLANICI_ADIN/merhaba:1.0
```

İmaj bilgisayarda olmadığı için Docker önce Docker Hub'dan indirir (`Unable to find image ... locally`, ardından `Pulling from ...`), sonra çalıştırır. Başka bir bilgisayarda da aynı komut çalışır.

## 5. Çıkış

```bash
docker logout
```

## Komut özeti

| Komut | Ne yapar? |
|---|---|
| `docker login` | Docker Hub'a giriş |
| `docker tag kaynak hedef` | İmaja yeni bir ad ve etiket ver |
| `docker push ad:etiket` | İmajı gönder |
| `docker pull ad:etiket` | İmajı indir |
| `docker search nginx` | Docker Hub'da imaj ara |
| `docker logout` | Çıkış |

> [!TIP]
> Docker Hub tek kayıt yeri (registry) değil. GitHub'ın kendi registry'si (`ghcr.io`) de aynı komutlarla çalışır: imaj adı `ghcr.io/kullanıcı-adı/imaj:etiket` olur ve `docker login ghcr.io` ile giriş yapılır.

## Dene

1. [08](../08-arg-ve-label/)'deki renkli sayfayı iki farklı renkte oluşturup `KULLANICI_ADIN/renkli:mavi` ve `KULLANICI_ADIN/renkli:kirmizi` olarak Docker Hub'a gönder.
2. Docker Hub'daki repo sayfasından repoyu özel (private) yap ve `docker logout` sonrası `docker pull` deneyince ne olduğuna bak.

---

Önceki: [11 - Kaynak Sınırları](../11-kaynak-sinirlari/) · Sonraki: [13 - Docker Compose](../13-compose/)
