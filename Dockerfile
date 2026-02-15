FROM node:24-alpine AS deps-server
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

FROM node:24-alpine AS deps-test
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci

FROM node:24-alpine AS server
WORKDIR /app
ENV NODE_ENV=production
COPY --from=deps-server /app/node_modules ./node_modules
COPY --chown=node:node server.coffee ./
COPY --chown=node:node config.cson ./
COPY --chown=node:node lib ./lib
COPY --chown=node:node web ./web
USER node
EXPOSE 8080
EXPOSE 9910
EXPOSE 9909/udp
CMD ["node", "-r", "coffeescript/register", "server.coffee"]

FROM node:24-alpine AS test
WORKDIR /app
ENV NODE_ENV=test
COPY --from=deps-test /app/node_modules ./node_modules
COPY . .
CMD ["npm", "test"]
