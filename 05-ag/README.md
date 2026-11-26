# 05 - Ağ

Container'ların birbirleriyle konuşması. Kendi ağını oluşturduğunda container'lar birbirini **isimle** bulabilir.

## Kendi ağını oluşturmak

```bash
docker network create --subnet 10.10.0.0/16 --gateway 10.10.0.1 benim-agim
```

`--subnet` ve `--gateway` zorunlu değil. Vermezsen Docker kendisi bir adres aralığı seçer. Burada kendi seçtiğimiz aralığın kullanıldığını görmek için verdik.

Bu ağda bir web sunucusu başlat:

```bash
docker run -d --name web --network benim-agim nginx:1.30-alpine
docker inspect web --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}'
```
```
10.10.0.2
```

Aynı ağdaki başka bir container, web sunucusuna IP yerine **adıyla** ulaşabilir:

```bash
docker run --rm --network benim-agim alpine:3.24 wget -q -O - http://web
```
```
...
<h1>Welcome to nginx!</h1>
...
```

Docker, kendi oluşturduğun ağlarda bir iç DNS sunucusu çalıştırır ve container adlarını IP'lere çevirir. IP'ler container yeniden oluşturulunca değişebilir, ama isim aynı kalır. Bu yüzden container'lar birbirine hep isimle bağlanmalı.

## Varsayılan ağda isim çözülmez

`--network` vermezsen container, Docker'ın varsayılan `bridge` ağına bağlanır. Orada isimle ulaşmak çalışmaz:

```bash
docker run --rm alpine:3.24 wget -q -T 3 -O - http://web
```
```
wget: bad address 'web'
```

Varsayılan ağda iki container birbirini isimle bulamaz, sadece IP ile ulaşabilir. Bu yüzden birlikte çalışacak container'lar için her zaman kendi ağını oluştur.

## Çalışan bir container'ı ağa bağlamak

```bash
docker run -d --name araci alpine:3.24 sleep 300
docker exec araci wget -q -T 3 -O - http://web        # bad address: farklı ağlarda

docker network connect benim-agim araci                # ağa bağla
docker exec araci wget -q -O - http://web              # şimdi çalışır

docker network disconnect benim-agim araci             # ağdan çıkar
```

Bir container aynı anda birden fazla ağa bağlı olabilir.

## Ağ komutları

```bash
docker network ls                    # bütün ağlar
docker network inspect benim-agim    # ayrıntılar, bağlı container'lar ve IP'leri
docker network rm benim-agim         # sil (bağlı container olmamalı)
docker network prune                 # kullanılmayan ağları sil
```

`docker network ls` her zaman şu üçünü de gösterir:

| Ağ | Anlamı |
|---|---|
| `bridge` | Varsayılan ağ. `--network` verilmezse buraya bağlanılır |
| `host` | Container, bilgisayarın ağını doğrudan kullanır. Port yönlendirmeye gerek kalmaz |
| `none` | Hiç ağ yok |

## Temizlik

```bash
docker rm -f web araci
docker network rm benim-agim
```

## Dene

1. `ekip-agi` adında bir ağ oluştur. Bu ağda `sunucu1` ve `sunucu2` adında iki Alpine container'ı (`sleep 300` ile) başlat.
2. `sunucu1`'in içinden `sunucu2`'ye isimle ping at: `docker exec sunucu1 ping -c 2 sunucu2`.
3. Aynı şeyi ağ vermeden başlattığın iki container'la dene ve farkı gör.

---

Önceki: [04 - Volume](../04-volume/) · Sonraki: [06 - Ortam Değişkenleri](../06-ortam-degiskenleri/)
