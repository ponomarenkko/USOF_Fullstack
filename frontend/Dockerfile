# Frontend Dockerfile
FROM node:18
WORKDIR /app
COPY package*.json ./
RUN npm ci || npm install
COPY . .
EXPOSE 8080
CMD ["npm","run","start"]
