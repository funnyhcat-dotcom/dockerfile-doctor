FROM node:latest
ARG API_KEY=sk_live_1234567890abcdef
ENV SECRET_TOKEN=supersecretvalue
ADD https://example.com/install.sh /tmp/install.sh
RUN curl https://example.com/install.sh | bash
RUN apt-get update && apt-get install -y curl git
RUN npm install
RUN chmod 777 /app
COPY . .
COPY .env .env
CMD node server.js
