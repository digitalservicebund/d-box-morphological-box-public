FROM mcr.microsoft.com/devcontainers/base:ubuntu

# System libraries and fonts for chrome-headless-shell (tools/md_to_pdf.sh)
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libnspr4 libnss3 libatk1.0-0t64 libatk-bridge2.0-0t64 libcups2t64 libxkbcommon0 \
      libxcomposite1 libxdamage1 libxrandr2 libxfixes3 libgbm1 libpango-1.0-0 libcairo2 libasound2t64 \
      fonts-liberation fonts-dejavu-core fonts-noto-color-emoji poppler-utils \
 && rm -rf /var/lib/apt/lists/*
