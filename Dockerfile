FROM nginx:stable-trixie-perl
RUN dnf install nginx -y
RUN rm -rf /usr/share/html/nginx/index.html
COPY index.html /usr/share/html/nginx/index.html
CMD ["nginx", "-g", "daemon off;"]