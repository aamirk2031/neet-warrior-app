FROM node:22-slim

RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY NEET-WARRIOR-DEPLOYMENT.zip /tmp/app.zip

RUN unzip -q /tmp/app.zip -d /app

RUN set -eux; \
    APP_DIR="$(find /app -type f -name package.json -not -path '*/node_modules/*' -printf '%h\n' | head -n 1)"; \
    test -n "$APP_DIR"; \
    cd "$APP_DIR"; \
    npm install --legacy-peer-deps --no-audit --no-fund; \
    npm run build; \
    echo "$APP_DIR" > /app/.appdir

ENV NODE_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["sh", "-c", "cd \"$(cat /app/.appdir)\" && npm start"]
