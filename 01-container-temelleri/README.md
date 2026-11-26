# 01 - Container Temelleri

Bir imajdan container oluşturmak, çalıştırmak, içine girmek, durdurmak ve silmek.

**İmaj** bir şablondur (içinde bir uygulama ve çalışması için gereken her şey var). **Container** ise o şablondan oluşturulmuş, çalışan bir kopyadır. Bir imajdan istediğin kadar container oluşturabilirsin.

## Komutlar

### Bir komut çalıştırıp çıkmak

```bash
docker run alpine:3.24 echo "Merhaba Docker"
```
```
Merhaba Docker
```

İmaj bilgisayarında yoksa Docker önce onu indirir (`pull`). Container `echo` komutunu çalıştırır ve komut bitince durur. Durmuş container silinmez:

```bash
docker ps -a
```
```
IMAGE         COMMAND                  STATUS
alpine:3.24   "echo 'Merhaba Docke…"   Exited (0) Less than a second ago
```

`docker ps` sadece çalışanları, `docker ps -a` durmuş olanları da gösterir. İşi bitince kendiliğinden silinsin istiyorsan `--rm` ekle:

```bash
docker run --rm alpine:3.24 cat /etc/os-release
```

### Arka planda çalışan bir container

```bash
docker run -d --name web nginx:1.30-alpine    # -d: arka planda (detached)
docker ps                                      # çalışıyor mu?
docker logs web                                # çıktıları
docker logs -f web                             # canlı takip (Ctrl+C ile çık)
```

`--name` vermezsen Docker rastgele bir isim verir. İsim vermek sonraki komutları kolaylaştırır.

### Container'ın içine girmek

```bash
docker exec -it web sh
```

`-it`, klavyeyle etkileşimli bir kabuk açar. İçeride `ls`, `cat`, `ps` gibi komutları çalıştırabilirsin. `exit` ile çıkınca container çalışmaya devam eder.

Tek bir komut çalıştırmak için kabuk açmak gerekmez:

```bash
docker exec web ls /usr/share/nginx/html
```

### Durdurmak, başlatmak, silmek

```bash
docker stop web       # durdur
docker start web      # aynı container'ı tekrar başlat
docker restart web    # durdur ve başlat
docker rm web         # sil (önce durdurulmuş olmalı)
docker rm -f web      # çalışıyor olsa bile zorla sil
```

Çalışan bir container'ı `-f` olmadan silmeye çalışınca:

```
Error response from daemon: cannot remove container "deneme": container is running: stop the container before removing or force remove
```

### İmajlar

```bash
docker images              # bilgisayardaki imajlar
docker pull nginx:1.30-alpine
docker rmi alpine:3.24     # imajı sil (onu kullanan container olmamalı)
```

### Temizlik

```bash
docker container prune     # durmuş bütün container'ları sil
docker image prune         # hiçbir container'ın kullanmadığı isimsiz imajları sil
docker system prune        # ikisi birden ve kullanılmayan ağlar
docker system df           # Docker ne kadar disk kullanıyor?
```

> [!WARNING]
> `docker system prune -a --volumes` her şeyi siler: kullanılmayan bütün imajları ve volume'lerdeki veriyi de. Ne yaptığından emin değilsen `-a` ve `--volumes` ekleme.

## İmaj etiketleri (tag)

`nginx:1.30-alpine` ifadesinde `nginx` imajın adı, `1.30-alpine` ise etiketidir. Etiket yazmazsan Docker `latest` etiketini kullanır. `latest` "en yeni" demek değildir, sadece varsayılan etiketin adıdır. Bu yüzden bu repodaki bütün örneklerde sürüm açıkça yazıldı.

## Dene

1. `alpine:3.24` imajından `deneme` adında, arka planda `sleep 300` çalıştıran bir container oluştur.
2. İçinde `ps` çalıştır. 1 numaralı sürecin `sleep` olduğunu gör.
3. Durdur, durumuna bak (`docker ps -a`), sonra sil.

```
PID   USER     TIME  COMMAND
    1 root      0:00 sleep 300
    7 root      0:00 ps
```

Container'da 1 numaralı süreç, `run` ile verdiğin komuttur. O komut bittiğinde container da durur.

---

Sonraki: [02 - İlk Dockerfile](../02-ilk-dockerfile/)
