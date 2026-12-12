FROM nginx:1.27-alpine

COPY index.html /usr/share/nginx/html/index.html

CMD ["/bin/sh", "-c", "val=$(printf '%s' \"${BACKEND_URL%/}\" | sed 's/\\\\/\\\\\\\\/g; s/\"/\\\\\"/g'); printf 'window.BACKEND_URL=\"%s\";\n' \"$val\" > /usr/share/nginx/html/config.js && exec nginx -g 'daemon off;'"]