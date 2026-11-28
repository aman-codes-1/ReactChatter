FROM node:22-alpine AS builder
WORKDIR /app

ENV GENERATE_SOURCEMAP=false
ENV DISABLE_ESLINT_PLUGIN=true

COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:22-alpine
WORKDIR /app

ARG PORT
ENV NODE_ENV=production
ENV PORT=${PORT}

RUN npm install -g serve

COPY --from=builder /app/build ./build

EXPOSE ${PORT}
CMD ["serve", "-s", "build"]