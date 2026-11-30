FROM node:20-alpine
WORKDIR /app
COPY package.json ./
COPY app ./app
ENV NODE_ENV=production
USER node
EXPOSE 3000
HEALTHCHECK --interval=10s --timeout=3s CMD wget -qO- http://localhost:3000/health || exit 1
CMD ["node", "app/server.js"]
