FROM node:22-alpine@sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa AS deps
WORKDIR /app
LABEL org.opencontainers.image.source="https://github.com/example/app" \
      org.opencontainers.image.description="Example production image"
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

FROM node:22-alpine@sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb AS runtime
WORKDIR /app
LABEL org.opencontainers.image.source="https://github.com/example/app" \
      org.opencontainers.image.description="Example production image"
ENV NODE_ENV=production
COPY --from=deps /app/node_modules ./node_modules
COPY src ./src
RUN addgroup -S app && adduser -S app -G app
USER app
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s CMD node src/healthcheck.js
CMD ["node", "src/server.js"]
