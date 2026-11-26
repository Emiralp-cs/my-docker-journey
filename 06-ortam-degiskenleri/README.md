# 06 - Ortam Değişkenleri

Aynı imajı farklı ayarlarla çalıştırmak. Ayarlar imaja yazılmaz, container başlarken **ortam değişkeni** olarak verilir. Böylece tek bir imaj hem test hem gerçek ortamda kullanılabilir.

## Dosyalar

- [`goster.sh`](goster.sh): Üç ortam değişkenini ekrana yazar
- [`Dockerfile`](Dockerfile): `ENV` ile iki değişkene varsayılan değer verir
- [`ayarlar.env`](ayarlar.env): Değişkenleri toplu vermek için bir dosya

```dockerfile
ENV SELAM="Merhaba" \
    RENK="mavi"
```

## Komutlar

```bash
cd 06-ortam-degiskenleri
docker build -t ortam:1.0 .
```

**Varsayılanlarla:**

```bash
docker run --rm ortam:1.0
```
```
SELAM:     Merhaba
KULLANICI: tanımlı değil
RENK:      mavi
```

**`-e` ile değer vermek:** `RENK`'in imajdaki varsayılan değeri ezilir.

```bash
docker run --rm -e KULLANICI=Ayse -e RENK=kirmizi ortam:1.0
```
```
SELAM:     Merhaba
KULLANICI: Ayse
RENK:      kirmizi
```

**Bir dosyadan toplu vermek:**

```bash
docker run --rm --env-file ayarlar.env ortam:1.0
```
```
SELAM:     Merhaba
KULLANICI: Emir
RENK:      yesil
```

**Bilgisayarındaki bir değişkeni aktarmak:** `-e` sonrasına sadece adı yazarsan değer, komutu çalıştırdığın terminaldeki değişkenden alınır.

```bash
export KULLANICI=Mert
docker run --rm -e KULLANICI ortam:1.0
```

Bir container'ın gördüğü bütün değişkenler: `docker run --rm ortam:1.0 env`.

## Dikkat: env dosyasında tırnak

`--env-file` dosyasında tırnaklar silinmez, değerin parçası olur. `KULLANICI="Emir"` yazarsan:

```
KULLANICI: "Emir"
```

Bu yüzden `ayarlar.env`'de tırnak kullanılmadı. (Docker Compose'un `.env` dosyası ise tırnakları siler. İkisi farklı davranır.)

## Şifreler ne olacak?

Ortam değişkenleri `docker inspect` ile görülebilir. Bu yüzden şifreleri `Dockerfile`'a `ENV` ile **asla** yazma. İmajı alan herkes görür. En azından `--env-file` ile çalışırken ver ve o dosyayı GitHub'a yükleme (`.gitignore`'a ekle).

## Dene

1. Kendi `benim.env` dosyanı oluşturup üç değişkeni de değiştir ve onunla çalıştır.
2. Hem `--env-file ayarlar.env` hem `-e RENK=mor` ver. Hangisi kazanıyor?

---

Önceki: [05 - Ağ](../05-ag/) · Sonraki: [07 - CMD ve ENTRYPOINT](../07-cmd-ve-entrypoint/)
