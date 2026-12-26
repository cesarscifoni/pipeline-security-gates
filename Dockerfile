# Imagem atualizada com versões sem CVEs críticos/altos conhecidos
FROM python:3.13-slim

WORKDIR /app

# Atualiza pacotes do sistema antes de instalar dependências
RUN apt-get update && apt-get upgrade -y && apt-get clean && rm -rf /var/lib/apt/lists/*

# Versão atualizada do flask sem vulnerabilidades conhecidas
RUN pip install --no-cache-dir flask==3.1.1

# Cria usuário não-root e copia apenas a aplicação
RUN useradd --create-home --shell /usr/sbin/nologin appuser
COPY --chown=appuser:appuser app.py .

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
