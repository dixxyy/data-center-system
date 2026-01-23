FROM node:14

WORKDIR /app

COPY package*.json ./

# update npm versi kalau perlu
RUN npm install -g npm@6

# install dependency project (WAJIB)
RUN npm install

COPY . .

RUN npm run build

EXPOSE 1337
CMD ["npm", "run", "start"]
