FROM nginx:alpine

# Install openssl for self-signed certificate
RUN apk add --no-cache openssl

# Copy static site
COPY index.html styles.css /usr/share/nginx/html/

# Copy nginx config
COPY nginx.conf /etc/nginx/nginx.conf

# Generate self-signed certificate for HTTPS (valid 365 days)
RUN mkdir -p /etc/nginx/ssl \
    && openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/key.pem \
    -out /etc/nginx/ssl/cert.pem \
    -subj "/C=US/ST=State/L=City/O=Resume/CN=localhost"

EXPOSE 80 443

CMD ["nginx", "-g", "daemon off;"]
