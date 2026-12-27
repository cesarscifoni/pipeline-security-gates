# Imagem Alpine mínima e atualizada (stdlib only, sem ferramentas de build/pip em runtime)
FROM python:3.13-alpine

WORKDIR /app

# Atualiza pacotes do sistema, remove pacotes Python de build não necessários em runtime e cria usuário não-root
RUN apk update && apk upgrade --no-cache \
    && rm -rf /usr/local/lib/python3.13/ensurepip \
       /usr/local/lib/python3.13/site-packages/pip* \
       /usr/local/lib/python3.13/site-packages/wheel* \
       /usr/local/lib/python3.13/site-packages/setuptools* \
       /usr/local/bin/pip* \
       /usr/local/bin/wheel* \
    && adduser -D -s /sbin/nologin appuser

COPY --chown=appuser:appuser app.py .

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
