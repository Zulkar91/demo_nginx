FROM nginx:alpine-slim

# Remove default Nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy custom website
COPY index.html /usr/share/nginx/html/index.html

# Expose HTTP port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]

