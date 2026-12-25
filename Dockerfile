FROM node:26-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN apk add --no-cache git

RUN npm ci

COPY . ./

RUN npm run build

FROM nginx:1.31.11-alpine

COPY --from=builder /app/dist /usr/share/nginx/html
