FROM node:14

# Set working directory
WORKDIR /app

# Copy package.json dan install dependencies
COPY package*.json ./
RUN npm install

# Copy semua source code
COPY . .

# Build Strapi
RUN npm run build

# Set environment PORT ke 8080 (Cloud Run default)
ENV PORT=8080

# Expose port 8080
EXPOSE 8080

# Start Strapi dengan env PORT
CMD ["npm", "run", "start"]
