FROM node:20-alpine

WORKDIR /app

# Copy root workspace config and package files
COPY package*.json ./
COPY shared/package.json ./shared/
COPY backend/package.json ./backend/

# Install workspace dependencies
RUN npm ci

# Copy shared and backend source code
COPY shared ./shared
COPY backend ./backend

# Generate Prisma client and build shared + backend
WORKDIR /app/backend
RUN npx prisma generate
WORKDIR /app
RUN npm run build --workspace=shared
RUN npm run build --workspace=backend

WORKDIR /app/backend
EXPOSE 5000
CMD ["sh", "-c", "npx prisma migrate deploy && node dist/index.js"]