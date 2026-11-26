FROM alpine:3.24

# İmajın içinde varsayılan değerleri olan ortam değişkenleri
ENV SELAM="Merhaba" \
    RENK="mavi"

COPY goster.sh /goster.sh
RUN chmod +x /goster.sh
CMD ["/goster.sh"]
