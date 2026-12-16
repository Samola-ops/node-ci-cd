FROM node:24.13.1-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY deploy .

EXPOSE 3000

CMD ["npm", "start"]