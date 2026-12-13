FROM nginx:alpine

RUN apk upgrade --no-cache

COPY app/ /usr/share/nginx/html/
COPY security/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]