# 11 - Kaynak Sınırları

Varsayılan olarak bir container bilgisayarın bütün belleğini ve işlemcisini kullanabilir. Hatalı bir uygulama bütün makineyi kilitleyebilir. `--memory` ve `--cpus` ile her container'a bir üst sınır verilir.

## Bellek sınırı

```bash
docker run -d --name sinirli --memory 64m --cpus 0.5 nginx:1.30-alpine
docker stats --no-stream sinirli
```
```
NAME      CPU %     MEM USAGE / LIMIT
sinirli   0.00%     2.691MiB / 64MiB
```

`LIMIT` sütunu artık bilgisayarın bütün belleğini değil, verdiğimiz 64 MB'ı gösteriyor. `docker stats` (`--no-stream` olmadan) bütün container'ları canlı olarak gösterir, `Ctrl+C` ile çıkılır.

**Sınırı aşan container ne olur?** Belleği durmadan büyüten bir komutla deneyelim (`tail /dev/zero` hiç bitmeyen bir satırı belleğe okumaya çalışır):

```bash
docker run --name bellek --memory 32m --memory-swap 32m alpine:3.24 sh -c 'tail /dev/zero'
echo $?
docker inspect bellek --format 'OOMKilled={{.State.OOMKilled}}'
```
```
137
OOMKilled=true
```

Çekirdek, sınırı aşan süreci öldürdü (OOM: out of memory). `137` çıkış kodu, sürecin `KILL` sinyaliyle öldürüldüğü anlamına gelir. `--memory-swap`'i belleğe eşit vermek, container'ın swap kullanarak sınırı aşmasını engeller.

```bash
docker rm bellek
```

## İşlemci sınırı

`--cpus 0.25`, container'ın bir işlemci çekirdeğinin en fazla dörtte birini kullanabileceği anlamına gelir. İşlemciyi sonuna kadar kullanan sonsuz bir döngüyle deneyelim:

```bash
docker run -d --name islemci --cpus 0.25 alpine:3.24 sh -c 'while :; do :; done'
docker stats --no-stream islemci
```

Denemede `CPU %` sütunu **24.66%** gösterdi. Döngü sınırsız çalışmak istese de %25'te tutuldu.

```bash
docker rm -f islemci
```

## Sınırları görmek ve değiştirmek

```bash
docker inspect sinirli --format 'Memory={{.HostConfig.Memory}} NanoCpus={{.HostConfig.NanoCpus}}'
```
```
Memory=67108864 NanoCpus=500000000
```

Değerler bayt (64 × 1024 × 1024) ve milyarda bir işlemci cinsinden.

Çalışan bir container'ın sınırı, yeniden oluşturmadan değiştirilebilir:

```bash
docker update --memory 128m --memory-swap 128m sinirli
docker stats --no-stream sinirli      # LIMIT: 128MiB
docker rm -f sinirli
```

| Seçenek | Anlamı |
|---|---|
| `--memory 64m` | En fazla 64 MB bellek (`k`, `m`, `g` birimleri kullanılabilir) |
| `--memory-swap 64m` | Bellek + swap toplamı. Belleğe eşitse swap kullanılamaz |
| `--cpus 0.5` | En fazla yarım çekirdek |

## Dene

1. `--memory 16m` ile bir Nginx container'ı başlat ve `docker stats` ile ne kadar bellek kullandığına bak.
2. İki sonsuz döngü container'ı başlat: birine `--cpus 0.5`, diğerine sınır verme. `docker stats` ile ikisini karşılaştır.

---

Önceki: [10 - Multi-stage](../10-multi-stage/) · Sonraki: [12 - Docker Hub](../12-docker-hub/)
