# Imagem slim atualizada, sem dependências externas (stdlib only) e sem CVEs críticos/altos corrigíveis
FROM python:3.13-slim

WORKDIR /app

# Atualiza pacotes do sistema e pip para mitigar CVEs corrigíveis
RUN apt-get update && apt-get upgrade -y && apt-get clean && rm -rf /var/lib/apt/lists/* \
    && python -m pip install --no-cache-dir --upgrade pip

# Cria usuário não-root e copia apenas a aplicação
RUN useradd --create-home --shell /usr/sbin/nologin appuser
COPY --chown=appuser:appuser app.py .

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
