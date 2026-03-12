FROM node:24-alpine AS development
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY prisma ./prisma/
COPY . .
RUN npx prisma generate
CMD ["npm", "run", "start:dev"]

FROM development AS builder
RUN npm run build
RUN npm prune --omit=dev


FROM node:24-alpine AS production
WORKDIR /app
COPY --chown=node:node --from=builder /app/package*.json ./
COPY --chown=node:node --from=builder /app/node_modules ./node_modules
COPY --chown=node:node --from=builder /app/dist ./dist
COPY --chown=node:node --from=builder /app/prisma ./prisma

USER node
EXPOSE 3000

CMD ["npm", "run", "start:prod"]