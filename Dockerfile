FROM node:18

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Indicates the port the image would like to expose.
EXPOSE 8080

# Install dependencies
RUN npm install

# Copy rest of the code
COPY . .

# Start your app
CMD ["node", "index.js"]
