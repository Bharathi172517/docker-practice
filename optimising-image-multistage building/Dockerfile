FROM node:20.20.0-alpine3.23 AS builder
WORKDIR /opt/backend
COPY package.json .
COPY *.js .
RUN npm install

FROM node:20.20.0-alpine3.23
RUN addgroup -S expense && \ 
    adduser -S expense -G expense && \ 
    mkdir /opt/backend && \ 
    chown -R expense:expense /opt/backend 
WORKDIR /opt/backend
USER expense
COPY --from=builder /opt/backend /opt/backend
ENV DB_HOST="mysql"
CMD ["node" ,"index.js"]
