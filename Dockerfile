# Use lightweight Nginx image
FROM nginx:alpine

# Copy your already-built frontend files into Nginx
COPY frontend/dist /usr/share/nginx/html

# Expose HTTP port 80
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]