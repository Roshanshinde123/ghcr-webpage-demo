FROM node:20-alpine

# Install OpenSSL required by Prisma on Alpine
RUN apk add --no-cache openssl

WORKDIR /app

# Copy root workspace config, package files, and Prisma schema BEFORE npm ci
COPY package*.json ./
COPY shared/package.json ./shared/
COPY backend/package.json ./backend/
COPY backend/prisma ./backend/prisma

# Install workspace dependencies (now prisma generate finds schema.prisma)
RUN npm ci

# Copy shared and backend source code
COPY shared ./shared
COPY backend ./backend

# Build shared and backend workspaces
RUN npm run build --workspace=shared
RUN npm run build --workspace=backend

WORKDIR /app/backend
EXPOSE 5000
CMD ["sh", "-c", "npx prisma migrate deploy && node dist/index.js"]