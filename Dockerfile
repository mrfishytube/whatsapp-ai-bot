FROM node:20-alpine

RUN apk add --no-cache openssl python3 make g++

WORKDIR /app

COPY package*.json ./
RUN npm install --include=dev && npm install --save tsconfig-paths

COPY prisma ./prisma
COPY prisma.config.ts ./
RUN DATABASE_URL="postgresql://dummy:dummy@localhost:5432/dummy" npx prisma generate

COPY tsconfig.json ./
COPY src ./src
COPY views ./views
COPY public ./public

RUN npm run build
RUN mkdir -p /app/logs /app/auth_info_baileys

ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000

CMD ["node", "-r", "tsconfig-paths/register", "build/index.js"]
