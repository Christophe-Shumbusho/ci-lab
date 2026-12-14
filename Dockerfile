FROM node:20

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

ARG APP_VERSION=dev

ENV APP_VERSION=$APP_VERSION

EXPOSE 3000

CMD ["npm", "start"]
