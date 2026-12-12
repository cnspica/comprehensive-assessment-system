FROM node:18-alpine

WORKDIR /app

# 容器内监听所有网卡，宿主机端口通过环境变量映射
ENV HOST=0.0.0.0 \
    PORT=4173 \
    NODE_ENV=production

COPY . .

EXPOSE 4173

CMD ["node", "server.js"]
