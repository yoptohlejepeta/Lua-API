# FROM openresty/openresty:1.25.3.1-0-jammy AS base
FROM openresty/openresty:jammy AS base
WORKDIR /app
COPY . .
# RUN apt install libluajit-5.1-dev lua5.1 -y
RUN apt install lua5.4 -y

RUN apt update
RUN apt install build-essential openssl libssl-dev m4 -y

# RUN luarocks install lapis
# RUN apk add mysql mysql-client
# RUN apk search mysql-dev
# RUN luarocks install luasql-sqlite3
# RUN luarocks install lapis LUA_INCDIR=/usr/local/include

RUN luarocks install --only-deps lua-api-dev-1.rockspec

# RUN lapis migrate

# CMD ["lapis", "migrate", "&", "lapis", "server"]
CMD [ "lapis", "server" ]
