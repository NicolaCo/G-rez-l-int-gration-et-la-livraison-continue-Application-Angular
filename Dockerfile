# ---- Build stage: build the Angular application ----
FROM node:22-alpine AS build
WORKDIR /app

# Dependencies first: this layer is reused as long as package*.json does not change
COPY package.json package-lock.json ./
RUN npm ci

# Sources then build (production configuration is the default in angular.json)
COPY . .
RUN npm run build -- --configuration production

# ---- Runtime stage: nginx server ----
FROM nginx:1.27-alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/dist/olympic-games-starter/browser /app
EXPOSE 80
