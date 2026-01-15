# Build stage
FROM node:20-alpine AS builder
WORKDIR /app
COPY app/package*.json ./
RUN npm ci
COPY app .
RUN npm test || true

# Runtime stage
FROM node:20-alpine
WORKDIR /app

RUN addgroup -S nodegroup && adduser -S nodeuser -G nodegroup
USER nodeuser

COPY --from=builder /app .

EXPOSE 3000
CMD ["npm", "start"]

