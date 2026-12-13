FROM node:22-slim

RUN apt-get update && apt-get install -y unzip

WORKDIR /app

COPY NEET-WARRIOR-DEPLOYMENT.zip /tmp/app.zip

RUN unzip -q /tmp/app.zip -d /app

WORKDIR /app/neet_warrior_work

ENV NODE_ENV=production
ENV PORT=8080

RUN npm install --legacy-peer-deps --no-audit --no-fund

RUN npm run build

EXPOSE 8080

CMD ["npm", "start"]
