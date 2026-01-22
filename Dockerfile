# Gunakan Node.js versi LTS (sesuai kebutuhan Strapi v3)
FROM node:14-alpine

# Set working directory
WORKDIR /usr/src/app

# Copy package.json dan package-lock.json dulu (biar caching lebih efisien)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy semua file project
COPY . .

# Build Strapi (opsional, kalau pakai build step)
RUN npm run build

# Expose port default Strapi
EXPOSE 1337

# Jalankan Strapi
CMD ["npm", "run", "start"]
