FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --legacy-peer-deps && npm install --no-save --no-audit --no-fund --legacy-peer-deps lightningcss-linux-x64-gnu

COPY . .
RUN npm run build

ENV NODE_ENV=production
ENV PORT=3000
ENV DATABASE_PATH=/data/fulbaria.db
ENV UPLOAD_DIR=/data/uploads

EXPOSE 3000

CMD ["npm", "start"]
