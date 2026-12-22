FROM node:22-alpine

WORKDIR /app

RUN apk add --no-cache openssl sqlite

RUN npm install -g pnpm@12.18.0

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
COPY prisma ./prisma/

RUN pnpm install --ignore-scripts

RUN pnpm exec prisma generate

COPY . .

RUN pnpm build

CMD ["sh", "-c", "npx prisma migrate deploy && pnpm start:production"]

RUN ls -lah /app/prisma/migrations