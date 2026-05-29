# Option 1: Simple & Fast Build (Recommended if Docker has network/DNS issues on macOS)
# This copies the pre-built 'dist' folder from the host machine directly.
# NOTE: Make sure to run 'npm run build' locally before building this Docker image.
FROM nginx:stable-alpine

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy build output from the host to Nginx html directory
COPY dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]


# ==========================================
# Option 2: Multi-Stage Build (Alternative)
# Uncomment the block below and comment out the block above to build entirely inside Docker.
# ==========================================
# FROM node:20-alpine AS builder
# WORKDIR /app
# COPY package*.json ./
# RUN npm ci
# COPY . .
# RUN npm run build
# 
# FROM nginx:stable-alpine
# COPY nginx.conf /etc/nginx/conf.d/default.conf
# COPY --from=builder /app/dist /usr/share/nginx/html
# EXPOSE 80
# CMD ["nginx", "-g", "daemon off;"]
