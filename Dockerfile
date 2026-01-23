# Strapi v3 paling aman di Node 14
FROM node:14-alpine

WORKDIR /usr/src/api

# Copy package.json dulu biar cache build kepake
COPY package.json ./

# Install Yarn di dalam container
RUN npm i -g yarn

# Install dependencies (resolutions akan kepake)
RUN yarn install

# Copy semua source code
COPY . .

# Build Admin UI Strapi
RUN yarn build

EXPOSE 1337

# Jalankan Strapi
CMD ["yarn", "start"]
