# 02 - İlk Dockerfile

Kendi imajını oluşturmak. **Dockerfile**, bir imajın nasıl oluşturulacağını adım adım anlatan bir tarif dosyasıdır.

## Dosyalar

- [`merhaba.sh`](merhaba.sh): Ekrana birkaç satır yazan küçük bir betik
- [`Dockerfile`](Dockerfile): Bu betiği Alpine imajının içine koyan tarif

```dockerfile
FROM alpine:3.24
COPY merhaba.sh /merhaba.sh
RUN chmod +x /merhaba.sh
CMD ["/merhaba.sh"]
```

| Talimat | Ne yapar? |
|---|---|
| `FROM` | Hangi imajın üzerine inşa edileceği. Her Dockerfile bununla başlar |
| `COPY` | Bilgisayarındaki bir dosyayı imajın içine kopyalar |
| `RUN` | İmaj oluşturulurken bir komut çalıştırır |
| `CMD` | Container başladığında çalışacak varsayılan komut |

## Komutlar

```bash
cd 02-ilk-dockerfile
docker build -t merhaba:1.0 .
docker run --rm merhaba:1.0
```
```
Merhaba! Bu yazı bir container'ın içinden geliyor.
Container'ın adı (hostname): ca03c7b92b3a
İşletim sistemi: Alpine Linux v3.24
```

`-t merhaba:1.0` imaja ad ve etiket verir. Sondaki `.` "bu klasördeki dosyaları kullan" demektir (build context).

Her `docker run`'da hostname farklıdır: her seferinde yeni bir container oluşur ve hostname container'ın kısa ID'sidir.

## Katmanlar

Dockerfile'daki her talimat imajda bir **katman** oluşturur:

```bash
docker history merhaba:1.0
```
```
CREATED BY                                      SIZE
CMD ["/merhaba.sh"]                             0B
RUN /bin/sh -c chmod +x /merhaba.sh # buildk…   8.19kB
COPY merhaba.sh /merhaba.sh # buildkit          8.19kB
CMD ["/bin/sh"]                                 0B
ADD alpine-minirootfs-3.24.4-x86_64.tar.gz /…   9.09MB
```

En alttaki iki satır Alpine imajının kendisi, üstteki üçü bizim eklediklerimiz. Katmanlar önbelleğe alınır. Betiği değiştirmeden tekrar `docker build` yaparsan her adım `CACHED` yazar ve build bir saniye sürer. Betiği değiştirirsen sadece `COPY` ve sonrası yeniden çalışır.

## Dene

1. `merhaba.sh`'e tarihi yazan bir satır ekle (`echo "Tarih: $(date)"`), imajı `merhaba:1.1` olarak yeniden oluştur ve çalıştır.
2. Build çıktısında hangi adımların önbellekten geldiğine bak.

---

Önceki: [01 - Container Temelleri](../01-container-temelleri/) · Sonraki: [03 - Statik Web Sitesi](../03-statik-web-sitesi/)
