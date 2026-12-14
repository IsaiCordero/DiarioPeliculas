# Compilación de Angular
FROM node:22-bookworm AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN node -v && npm run build

# Servidor web
FROM nginx:alpine

COPY --from=build /app/dist/peliculas/browser /usr/share/nginx/html

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
