# 09 - Healthcheck

Bir container'ın "çalışıyor" görünmesi, içindeki uygulamanın gerçekten iş yaptığı anlamına gelmez. Süreç ayakta olup sayfa hata veriyor olabilir. **HEALTHCHECK**, Docker'a uygulamanın gerçekten sağlıklı olup olmadığını nasıl kontrol edeceğini söyler.

## Dosya

[`Dockerfile`](Dockerfile):

```dockerfile
FROM nginx:1.30-alpine
HEALTHCHECK --interval=5s --timeout=3s --start-period=5s --retries=3 \
    CMD ["wget", "-q", "-O", "/dev/null", "http://127.0.0.1/"]
```

| Seçenek | Anlamı |
|---|---|
| `--interval=5s` | Kaç saniyede bir kontrol edilsin |
| `--timeout=3s` | Kontrol en fazla ne kadar sürebilir |
| `--start-period=5s` | Uygulamanın açılması için tanınan süre. Bu sürede başarısız kontroller sayılmaz |
| `--retries=3` | Kaç başarısız kontrolden sonra "sağlıksız" denilsin |

Komut 0 ile çıkarsa sağlıklı, başka bir değerle çıkarsa başarısız sayılır. `wget` sayfayı alamazsa zaten 0 dışında bir kodla çıkar. Nginx'in Alpine imajında `curl` yok ama `wget` var, bu yüzden kontrol `wget` ile yapıldı. Komut, [07](../07-cmd-ve-entrypoint/)'deki gibi exec biçiminde (köşeli parantezle) yazıldı.

## Komutlar

```bash
cd 09-healthcheck
docker build -t saglikli:1.0 .
docker run -d --name saglik -p 8080:80 saglikli:1.0
docker ps
```

İlk saniyelerde durum `starting`, birkaç saniye sonra `healthy`:

```
NAMES     STATUS
saglik    Up 8 seconds (healthy)
```

## Bozup izlemek

Sitenin ana sayfasını silelim. Nginx çalışmaya devam eder ama sayfa artık hata verir:

```bash
docker exec saglik rm /usr/share/nginx/html/index.html
docker ps
```

Denemede 13 saniye sonra (3 başarısız kontrol × 5 saniye):

```
NAMES     STATUS
saglik    Up 20 seconds (unhealthy)
```

Son kontrollerin sonucu:

```bash
docker inspect saglik --format '{{json .State.Health}}'
```

> [!NOTE]
> Docker, `unhealthy` olan bir container'ı kendiliğinden yeniden başlatmaz. Durumu sadece işaretler. Bu bilgiyi Docker Compose'un `depends_on` ayarı ([13](../13-compose/)) veya Kubernetes gibi araçlar kullanır.

```bash
docker rm -f saglik
```

## Healthcheck'i `docker run`'da vermek

Dockerfile'a dokunmadan da verilebilir:

```bash
docker run -d --name saglik2 \
  --health-cmd "wget -q -O /dev/null http://127.0.0.1/ || exit 1" \
  --health-interval 5s \
  nginx:1.30-alpine
```

## Dene

1. `--retries` değerini 1 yapıp imajı yeniden oluştur. Ana sayfayı silince ne kadar sürede `unhealthy` oluyor?
2. Sağlıksız hale getirdiğin container'da `index.html`'i geri oluştur (`docker exec saglik sh -c 'echo merhaba > /usr/share/nginx/html/index.html'`). Tekrar `healthy` oluyor mu?

---

Önceki: [08 - ARG ve LABEL](../08-arg-ve-label/) · Sonraki: [10 - Multi-stage](../10-multi-stage/)
