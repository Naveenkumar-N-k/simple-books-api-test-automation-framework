# node.js runtime environment
FROM node:24-bookworm-slim

# creating project directory inside container
WORKDIR /test

# copying dependency files
COPY ./package*.json .

# installing dependencies
RUN npm ci

# copying all project files
COPY . .

# run command after container starts
CMD ["npx","playwright","test"]