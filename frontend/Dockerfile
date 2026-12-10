# Sealed frontend build — students must not edit this image for homework.
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci || npm install
COPY . ./
RUN npm run build
CMD cp -r build/. result_build/
