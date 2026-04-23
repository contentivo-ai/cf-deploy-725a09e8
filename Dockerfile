FROM node:18-alpine
RUN npm i -g serve
WORKDIR /app
COPY . .
ENV PORT=8080
EXPOSE 8080
CMD ["sh", "-c", "serve . -l tcp://0.0.0.0:${PORT}"]
