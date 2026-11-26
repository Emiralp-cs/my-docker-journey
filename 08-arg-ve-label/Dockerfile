FROM nginx:1.30-alpine

# ARG: sadece imaj oluşturulurken (build) kullanılan değişken.
# Varsayılan değeri var, docker build --build-arg RENK=... ile değiştirilir.
ARG RENK=steelblue

# LABEL: imaja eklenen bilgi etiketleri (sahibi, açıklama vb.)
LABEL org.opencontainers.image.title="Renkli Sayfa" \
      org.opencontainers.image.authors="Emiralp-cs" \
      renk="${RENK}"

COPY sablon.html /usr/share/nginx/html/index.html

# Sayfadaki __RENK__ yazılarını seçilen renkle değiştir
RUN sed -i "s/__RENK__/${RENK}/g" /usr/share/nginx/html/index.html
