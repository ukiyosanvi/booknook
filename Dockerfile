# Create a Dockerfile in the project root. It must:

# Start from a Node image and set a WORKDIR.
# Copy the package files, then run npm ci before copying the rest of the code (so Docker can cache the install layer).
# Copy the rest of the code.
# EXPOSE 5000.
# Start the API with node server.js.
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
EXPOSE 5000
CMD ["node", "server.js"]
