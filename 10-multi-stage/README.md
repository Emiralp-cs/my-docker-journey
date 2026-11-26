# 10 - Multi-stage Build

Bir programı **derlemek** için gereken araçlar, onu **çalıştırmak** için gerekmez. Multi-stage build, derlemeyi büyük bir imajda yapıp sadece sonucu küçük bir imaja taşır.

Örnek olarak birkaç satırlık bir C programı kullanıldı. C bilmene gerek yok, program sadece ekrana bir satır yazıyor. Önemli olan Dockerfile.

## Dosyalar

- [`merhaba.c`](merhaba.c): Ekrana bir satır yazan program
- [`Dockerfile`](Dockerfile): İki aşamalı build
- [`Dockerfile.tek`](Dockerfile.tek): Karşılaştırma için tek aşamalı sürüm

```dockerfile
# 1. aşama: derle
FROM gcc:16 AS derleme
WORKDIR /kaynak
COPY merhaba.c .
RUN gcc -static -O2 -o merhaba merhaba.c

# 2. aşama: çalıştır
FROM scratch
COPY --from=derleme /kaynak/merhaba /merhaba
CMD ["/merhaba"]
```

- Her `FROM` yeni bir aşama başlatır. `AS derleme` ona bir isim verir.
- `COPY --from=derleme`, önceki aşamadan dosya alır. İlk aşamadaki her şey (derleyici, araçlar, kaynak kod) son imajda **yer almaz**.
- `scratch` Docker'ın tamamen boş özel imajıdır: içinde dosya, kabuk, hiçbir şey yok.
- `-static`, programı başka hiçbir dosyaya ihtiyaç duymayacak şekilde derler. Boş bir imajda çalışabilmesi için bu gerekli.

## Komutlar

```bash
cd 10-multi-stage
docker build -t merhaba-c:cok-asamali .
docker build -t merhaba-c:tek-asamali -f Dockerfile.tek .

docker run --rm merhaba-c:cok-asamali
docker run --rm merhaba-c:tek-asamali
```

İkisi de aynı şeyi yazar:

```
Merhaba! Ben C ile yazılmış küçük bir programım.
```

Ama boyutlarına bak:

```bash
docker images merhaba-c
```

Tek aşamalı imaj, içinde bütün derleyiciyi taşıdığı için **1 GB'tan büyüktür**. Çok aşamalı imaj ise sadece programdan oluşur ve **1 MB civarındadır**: bin kattan fazla fark. Çok aşamalı imajın katmanları:

```bash
docker history merhaba-c:cok-asamali
```
```
CREATED BY                                 SIZE
CMD ["/merhaba"]                           0B
COPY /kaynak/merhaba /merhaba # buildkit   791kB
```

Küçük imajın faydaları:

- Daha hızlı indirilir ve başlar
- Daha az yer kaplar
- İçinde saldırganın kullanabileceği araç yok, güvenlik açığı tarayıcılarının bulacağı paket de yok

Bunun bedeli: içinde kabuk olmadığı için container'a giremezsin.

```bash
docker run --rm merhaba-c:cok-asamali sh
```
```
... exec: "sh": executable file not found in $PATH
```

## Gerçek hayatta

Aynı yöntem bütün derlenen dillerde kullanılır:

| Dil | 1. aşama (derleme) | 2. aşama (çalıştırma) |
|---|---|---|
| Java | JDK imajı (`javac` ile derle) | JRE imajı |
| Go | `golang` imajı | `scratch` veya `distroless` |
| Node.js / React | `node` imajı (`npm run build`) | `nginx` (sadece oluşan dosyalar) |

## Dene

1. `Dockerfile`'da `-static`'i silip yeniden build et ve çalıştır. Neden çalışmadığını düşün. (İpucu: program, sistemdeki C kütüphanesini arıyor ama `scratch`'te hiçbir şey yok.)
2. 2. aşamada `FROM scratch` yerine `FROM alpine:3.24` kullan. İmaj ne kadar büyüdü, ve artık `sh` ile içine girebiliyor musun?

---

Önceki: [09 - Healthcheck](../09-healthcheck/) · Sonraki: [11 - Kaynak Sınırları](../11-kaynak-sinirlari/)
