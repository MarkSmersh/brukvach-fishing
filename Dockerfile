FROM node:24 AS node

WORKDIR /app

COPY . .

RUN npm i

RUN npm run build

FROM gcr.io/distroless/nodejs24-debian12

COPY --from=node /app/ .

ENV DB_STRING="postgres://ss:445552@localhost:5432/brukvach_fishing"

# JWT_TOKEN and ADMIN_TOKEN could be generated with npm run crypto

ENV JWT_TOKEN="4b70c87599bc279a155b28c934520d63a4e341b69f13dee44efc90b0825e24c80dfc2500b70ff5f4656b1b466c6dffafb4c3f81943c5baa5528ea721a5c3e334"

ENV ADMIN_TOKEN="2b08e5b095d3f495b93bfa4f3687eaf195498da613cb4d63ff19d4c4f6b45510ae4a9659def8063ee275692a8415c9e2b591bc7880063026e81a28984e723b7d"

# micro-slop

ENV MIKRO_ORM_TYPE=postgresql

CMD ["./build/index.js"]

EXPOSE 3000
