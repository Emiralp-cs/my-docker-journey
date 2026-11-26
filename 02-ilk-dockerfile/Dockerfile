# Temel imaj: her Dockerfile bir FROM ile başlar
FROM alpine:3.24

# Betiği imajın içine kopyala ve çalıştırılabilir yap
COPY merhaba.sh /merhaba.sh
RUN chmod +x /merhaba.sh

# Container başladığında çalışacak komut
CMD ["/merhaba.sh"]
