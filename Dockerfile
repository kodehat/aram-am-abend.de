FROM node:25.2.1-alpine3.21 AS builder

WORKDIR /app

COPY . /app/

RUN npm install && npm run build

FROM nginx:1.31.10-alpine

COPY nginx.conf /etc/nginx/conf.d/nginx-www-redirect.conf
COPY --from=builder /app/dist /usr/share/nginx/html
