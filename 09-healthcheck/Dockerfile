FROM nginx:1.30-alpine

# Her 5 saniyede ana sayfayı iste. Üst üste 3 kez cevap alınamazsa
# container "unhealthy" (sağlıksız) olarak işaretlenir.
HEALTHCHECK --interval=5s --timeout=3s --start-period=5s --retries=3 \
    CMD ["wget", "-q", "-O", "/dev/null", "http://127.0.0.1/"]
