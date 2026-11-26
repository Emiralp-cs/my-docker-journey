# ---------- 1. aşama: derle ----------
# gcc imajında C derleyicisi ve bütün araçları var (çok büyük bir imaj)
FROM gcc:16 AS derleme
WORKDIR /kaynak
COPY merhaba.c .
# -static: program çalışmak için başka hiçbir dosyaya ihtiyaç duymasın
RUN gcc -static -O2 -o merhaba merhaba.c

# ---------- 2. aşama: çalıştır ----------
# scratch: tamamen boş bir imaj. İçinde kabuk bile yok.
FROM scratch
# 1. aşamadan sadece derlenmiş programı al
COPY --from=derleme /kaynak/merhaba /merhaba
CMD ["/merhaba"]
