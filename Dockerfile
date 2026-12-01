FROM nginx:stable-alpine
COPY index.html *.js *.css /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY 40-wayforward-config.sh /docker-entrypoint.d/40-wayforward-config.sh
RUN chmod 755 /docker-entrypoint.d/40-wayforward-config.sh
EXPOSE 80
