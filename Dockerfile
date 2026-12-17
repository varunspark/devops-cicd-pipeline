# Small official Node.js image
FROM node:24-alpine

# Folder inside the container
WORKDIR /app

# Copy only what the app needs
COPY package.json server.js ./

# Don't run as the admin (root) user
USER node

EXPOSE 3000
CMD ["node", "server.js"]
