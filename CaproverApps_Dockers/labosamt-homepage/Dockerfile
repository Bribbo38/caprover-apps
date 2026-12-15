FROM nginx:latest

# Set working directory
WORKDIR /usr/share/nginx/html

# Copy local index.html to the container
COPY index.html ./

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]