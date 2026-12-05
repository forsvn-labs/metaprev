# syntax=docker/dockerfile:1

FROM oven/bun:1.4.3-debian
WORKDIR /app/site

COPY site/package.json site/bun.lock ./
RUN --mount=type=cache,target=/root/.bun/install/cache \
    bun install --frozen-lockfile --production

COPY site/public ./public
COPY site/data ./data
COPY site/views ./views
COPY site/lib ./lib
COPY app/src /app/app/src
COPY site/server.ts ./server.ts

ENV HOST=0.0.0.0 PORT=4323 SITE_URL=https://metaprev.forsvn.com PUBLIC_INDEXING=off METAPREV_PRIVATE_EDGE=on
USER bun
EXPOSE 4323
CMD ["bun", "server.ts"]
