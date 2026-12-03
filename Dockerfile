# Bang deploy shell: a tiny loader image. The app itself arrives at
# container start as a GitHub Release asset (see start.js — the loader
# logic is AES-256-GCM encrypted in that file, decrypted at boot with
# SPECIAL_KEY; the auditable plaintext is loader.plain.js in the build dir).
FROM node:24-bookworm-slim@sha256:dc26ae92c9fb15cf6b1d63e20f0944b2efe0f115b20e00be48fb23fceb061c54
RUN apt-get update && apt-get install -y --no-install-recommends unzip ca-certificates \
    && rm -rf /var/lib/apt/lists/*
ENV NODE_ENV=production
ENV DASHBOARD_ENABLED=true
WORKDIR /app
COPY start.js ./
RUN useradd -m -u 1001 app && mkdir -p /app/logs && chown -R app:app /app
USER app
EXPOSE 3000 9090
CMD ["node", "start.js"]
