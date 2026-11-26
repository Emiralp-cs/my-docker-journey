# 08 - ARG ve LABEL

**ARG**, imaj oluşturulurken (build sırasında) değer vermeyi sağlar. **LABEL**, imaja bilgi etiketleri ekler.

## Dosyalar

- [`sablon.html`](sablon.html): Rengi `__RENK__` yazan bir sayfa şablonu
- [`Dockerfile`](Dockerfile): Build sırasında seçilen rengi şablona yazar

```dockerfile
ARG RENK=steelblue
LABEL org.opencontainers.image.title="Renkli Sayfa" \
      org.opencontainers.image.authors="Emiralp-cs" \
      renk="${RENK}"
COPY sablon.html /usr/share/nginx/html/index.html
RUN sed -i "s/__RENK__/${RENK}/g" /usr/share/nginx/html/index.html
```

## Aynı Dockerfile'dan iki farklı imaj

```bash
cd 08-arg-ve-label
docker build -t renkli:mavi .                              # varsayılan: steelblue
docker build --build-arg RENK=tomato -t renkli:kirmizi .   # kırmızımsı

docker run -d --name mavi    -p 8080:80 renkli:mavi
docker run -d --name kirmizi -p 8081:80 renkli:kirmizi
```

http://localhost:8080 mavi, http://localhost:8081 kırmızı bir sayfa açar. Renk olarak CSS'in tanıdığı herhangi bir renk adı verilebilir: `seagreen`, `gold`, `purple`...

```bash
docker rm -f mavi kirmizi
```

## ARG ve ENV farkı

ARG'ın değeri sadece build sırasında vardır. Çalışan container onu bilmez:

```bash
docker run --rm --entrypoint env renkli:kirmizi | grep RENK     # hiçbir şey yazmaz
```

| | ARG | ENV ([06](../06-ortam-degiskenleri/)) |
|---|---|---|
| Ne zaman var? | Sadece build sırasında | Build sırasında ve container çalışırken |
| Nasıl değiştirilir? | `docker build --build-arg` | `docker run -e` |
| Ne için? | İmajın nasıl oluşturulacağını değiştirmek | Çalışan uygulamanın ayarları |

> [!WARNING]
> ARG ile şifre verme. Değerler `docker history` çıktısında görünebilir.

## LABEL'lara bakmak

```bash
docker inspect renkli:kirmizi --format '{{json .Config.Labels}}'
```
```
"org.opencontainers.image.authors": "Emiralp-cs",
"org.opencontainers.image.title": "Renkli Sayfa",
"renk": "tomato"
```

(Çıktıda Nginx imajından gelen etiketler de görünür.) `org.opencontainers.image.*` adları, birçok aracın tanıdığı standart etiket adlarıdır. GitHub da imajın hangi repoya ait olduğunu `org.opencontainers.image.source` etiketinden anlar.

Etikete göre filtrelemek de mümkün:

```bash
docker images --filter "label=renk=tomato"
```

## Dene

1. `gold` renkli bir imaj oluştur ve `renkli:sari` olarak etiketle.
2. Dockerfile'a `ARG BASLIK="Merhaba"` ekle ve sayfadaki başlığı da build sırasında seçilebilir yap.

---

Önceki: [07 - CMD ve ENTRYPOINT](../07-cmd-ve-entrypoint/) · Sonraki: [09 - Healthcheck](../09-healthcheck/)
