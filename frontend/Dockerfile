# Production image for Railway: build the Vite app, serve it with Caddy.
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM caddy:2-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY entrypoint.sh /entrypoint.sh
COPY --from=build /app/dist /srv
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
