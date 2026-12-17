# Stage 1: install tools, lint and test
FROM node:24-alpine AS test
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY eslint.config.js server.js server.test.js ./
RUN npm run lint && npm test

# Stage 2: the small image that actually runs
FROM node:24-alpine
RUN apk upgrade --no-cache && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
WORKDIR /app
COPY --from=test /app/package.json /app/server.js ./
USER node
EXPOSE 3000
CMD ["node", "server.js"]
