# 07 - CMD ve ENTRYPOINT

İkisi de container başladığında ne çalışacağını söyler. Farkları, `docker run` sırasında nasıl değiştirildikleri.

## Dosyalar

- [`Dockerfile`](Dockerfile): Bir adrese 3 kez ping atan bir imaj
- [`Dockerfile.bicim`](Dockerfile.bicim): Shell ve exec biçimi arasındaki fark

```dockerfile
ENTRYPOINT ["ping", "-c", "3"]
CMD ["localhost"]
```

Container başlarken ikisi birleştirilir: `ping -c 3 localhost`.

## Komutlar

```bash
cd 07-cmd-ve-entrypoint
docker build -t pinger:1.0 .
docker run --rm pinger:1.0
```
```
PING localhost (127.0.0.1): 56 data bytes
64 bytes from 127.0.0.1: seq=0 ttl=64 time=0.046 ms
64 bytes from 127.0.0.1: seq=1 ttl=64 time=0.055 ms
64 bytes from 127.0.0.1: seq=2 ttl=64 time=0.061 ms
```

**İmaj adından sonra yazdığın her şey CMD'nin yerine geçer.** ENTRYPOINT aynı kalır:

```bash
docker run --rm pinger:1.0 127.0.0.1      # ping -c 3 127.0.0.1
docker run --rm pinger:1.0 docker.com     # internet varsa: ping -c 3 docker.com
```

Yani bu imaj artık "ping atan bir araç" gibi davranıyor, sen sadece adresi veriyorsun.

**ENTRYPOINT'i değiştirmek** için ayrı bir seçenek gerekir:

```bash
docker run --rm --entrypoint echo pinger:1.0 "ENTRYPOINT de değişti"
```

**Sadece CMD olan bir imajda** ise imaj adından sonra yazdığın komut CMD'nin tamamen yerine geçer. Alpine imajında sadece `CMD ["/bin/sh"]` var, bu yüzden şu çalışır:

```bash
docker run --rm alpine:3.24 echo "CMD yerine bu"
```

| | CMD | ENTRYPOINT |
|---|---|---|
| `docker run imaj X` | X, CMD'nin yerine geçer | X, ENTRYPOINT'e argüman olarak eklenir |
| Nasıl değiştirilir? | İmaj adından sonra yazarak | `--entrypoint` ile |
| Ne zaman? | Değiştirilebilir varsayılan komut | İmaj hep aynı programı çalıştıracaksa |

## Shell biçimi ve exec biçimi

`CMD` ve `ENTRYPOINT` iki şekilde yazılabilir:

```dockerfile
CMD echo $MESAJ             # shell biçimi
CMD ["echo", "$MESAJ"]      # exec biçimi (köşeli parantez)
```

[`Dockerfile.bicim`](Dockerfile.bicim)'de `MESAJ="Merhaba"` tanımlı. İki biçimin çıktısı:

| Biçim | Çıktı | Neden? |
|---|---|---|
| `CMD echo $MESAJ` | `Merhaba` | Komut `/bin/sh -c` ile çalışır, kabuk değişkeni çözer |
| `CMD ["echo", "$MESAJ"]` | `$MESAJ` | Kabuk yok, `echo` metni olduğu gibi alır |

Denemek için:

```bash
docker build -t bicim -f Dockerfile.bicim .
docker run --rm bicim                       # $MESAJ
```

Sonra dosyada exec satırını yoruma alıp shell satırını aç, tekrar build edip çalıştır.

Genelde **exec biçimi tercih edilir:** komut tam olarak yazdığın gibi çalışır, araya kabuk girmez. Shell biçiminde birden fazla komut yazarsan (`CMD sleep 300; echo bitti`) container'daki 1 numaralı süreç programın kendisi değil `/bin/sh` olur:

```
PID   USER     TIME  COMMAND
    1 root      0:00 /bin/sh -c sleep 300; echo bitti
    8 root      0:00 sleep 300
```

Değişken gerekiyorsa kabuk açıkça çağırılabilir: `CMD ["sh", "-c", "echo $MESAJ"]`.

## Dene

1. `pinger:1.0` ile 5 kez ping atmak için ne yapman gerekir? (İpucu: `-c 3` ENTRYPOINT'te.)
2. ENTRYPOINT'i `["ping"]`, CMD'yi `["-c", "3", "localhost"]` yap. Şimdi `docker run --rm pinger -c 5 localhost` çalışır mı?

---

Önceki: [06 - Ortam Değişkenleri](../06-ortam-degiskenleri/) · Sonraki: [08 - ARG ve LABEL](../08-arg-ve-label/)
