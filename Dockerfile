FROM node:14

# Set working directory
WORKDIR /app

# Copy package.json dan install dependencies
COPY package*.json ./

COPY .env .

ENV NODE_ENV production

RUN npm install

# Copy semua source code
COPY . .

# Build Strapi
RUN npm run build

# Expose port 8080
EXPOSE 8080

# Start Strapi dengan env PORT
CMD ["npm", "run", "start"]
