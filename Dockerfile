FROM node:20-slim

WORKDIR /app

# 1) Backend deps
COPY tour-chatbot-backend/package*.json ./tour-chatbot-backend/
RUN cd tour-chatbot-backend && npm ci

# 2) Frontend deps + build
COPY tour-chatbot-fe/package*.json ./tour-chatbot-fe/
RUN cd tour-chatbot-fe && npm ci

COPY tour-chatbot-fe ./tour-chatbot-fe
RUN cd tour-chatbot-fe && npm run build

# 3) Backend source + data
COPY tour-chatbot-backend ./tour-chatbot-backend

# 4) Copy FE build -> backend/public
RUN mkdir -p /app/tour-chatbot-backend/public \
  && if [ -d "/app/tour-chatbot-fe/dist" ]; then cp -r /app/tour-chatbot-fe/dist/* /app/tour-chatbot-backend/public/; fi \
  && if [ -d "/app/tour-chatbot-fe/build" ]; then cp -r /app/tour-chatbot-fe/build/* /app/tour-chatbot-backend/public/; fi

WORKDIR /app/tour-chatbot-backend

ENV PORT=7860
EXPOSE 7860

CMD ["npm", "start"]
