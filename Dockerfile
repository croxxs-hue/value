# Use official Node.js LTS image
FROM node:18-alpine

# Create app directory
WORKDIR /app

# Copy package.json and package-lock.json first (better caching)
COPY package*.json ./

# Install dependencies (only production dependencies)
RUN npm install --production

# Copy rest of the application
COPY . .

# Expose your server port (change if not 3000)
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
