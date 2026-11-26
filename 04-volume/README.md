# 04 - Volume

Container silinince içindeki veri de silinir. Verinin kalıcı olması için **volume** kullanılır.

## Önce sorunu görelim

Bir container içinde dosya oluşturup container'ı silelim:

```bash
docker run --name gecici alpine:3.24 sh -c 'echo "kaybolacak" > /not.txt'
docker rm gecici
docker run --rm alpine:3.24 cat /not.txt
```
```
cat: can't open '/not.txt': No such file or directory
```

Dosya, silinen container'la birlikte gitti. Yeni container imajdan sıfırdan oluşturulduğu için onu görmez. Bir veritabanının verisini böyle tutsaydık, her güncellemede her şeyi kaybederdik.

## Volume ile

```bash
docker volume create notlar
```

Üç ayrı container aynı volume'ü kullanıyor. Her biri işini yapıp siliniyor (`--rm`):

```bash
docker run --rm -v notlar:/veri alpine:3.24 sh -c 'echo "ilk not" >> /veri/notlar.txt'
docker run --rm -v notlar:/veri alpine:3.24 sh -c 'echo "ikinci not" >> /veri/notlar.txt'
docker run --rm -v notlar:/veri alpine:3.24 cat /veri/notlar.txt
```
```
ilk not
ikinci not
```

Container'lar silindi ama veri volume'de kaldı. `-v notlar:/veri`, `notlar` volume'ünü container'ın içinde `/veri` dizinine bağlar.

## Volume komutları

```bash
docker volume ls                # bütün volume'ler
docker volume inspect notlar    # ayrıntılar
docker volume rm notlar         # sil (veri gider)
docker volume prune             # hiçbir container'ın kullanmadığı volume'leri sil
```

`inspect` çıktısındaki `Mountpoint`, verinin Docker'ın çalıştığı makinede nerede durduğunu gösterir. Linux'ta `/var/lib/docker/volumes/notlar/_data` olur. Mac'te Docker kendi sanal makinesinde çalıştığı için bu dizini Mac'in dosyalarında göremezsin.

Bir container'ın kullandığı volume silinemez:

```
Error response from daemon: remove notlar: volume is in use - [5023c28b95b7...]
```

## Volume mu, bind mount mu?

| | Volume (`-v isim:/yol`) | Bind mount (`-v /klasör:/yol`) |
|---|---|---|
| Veri nerede? | Docker'ın yönettiği bir yerde | Bilgisayarındaki bir klasörde |
| Kim yönetir? | Docker (`docker volume ...`) | Sen |
| Ne zaman? | Veritabanı verisi gibi kalıcı veri | Geliştirirken kodu container'a vermek ([03](../03-statik-web-sitesi/)) |

`-v`'nin sol tarafı `/` veya `./` ile başlıyorsa bind mount, bir isimse volume'dür.

## Dene

1. `sayac` adında bir volume oluştur. Her çalıştığında volume'deki bir dosyaya bir satır ekleyen ve dosyadaki satır sayısını yazan bir komut hazırla: `sh -c 'echo x >> /veri/s.txt; wc -l < /veri/s.txt'`. Üç kez çalıştır, sayının arttığını gör.
2. Volume'ü sil ve tekrar çalıştır. Sayı 1'den başlar.

---

Önceki: [03 - Statik Web Sitesi](../03-statik-web-sitesi/) · Sonraki: [05 - Ağ](../05-ag/)
