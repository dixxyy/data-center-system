FROM node:14-alpine
WORKDIR /app

COPY package*.json ./

RUN npm install -g npm@6

COPY . .
RUN npm run build

EXPOSE 1337
CMD ["npm", "run", "start"]
