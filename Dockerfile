FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --legacy-peer-deps && npm install --no-save --no-audit --no-fund --legacy-peer-deps lightningcss-linux-x64-gnu

COPY . .
RUN npx vite build && npx esbuild server.ts --bundle --platform=node --format=esm --external:@vitejs/devtools/config --external:vite --banner:js="import { createRequire } from 'module'; const require = createRequire(import.meta.url);" --outfile=dist/server.js

ENV NODE_ENV=production
ENV PORT=3000
ENV DATABASE_PATH=/data/fulbaria.db
ENV UPLOAD_DIR=/data/uploads

EXPOSE 3000

CMD ["npm", "start"]
