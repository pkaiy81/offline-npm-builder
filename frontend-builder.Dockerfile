# frontend-builder.Dockerfile
FROM node:18-alpine

WORKDIR /opt/app

# 依存だけをこのイメージ内に固定しておく
COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci

# 依存は /opt/app/node_modules に入る
ENV NODE_PATH=/opt/app/node_modules
ENV PATH=/opt/app/node_modules/.bin:$PATH

# 実際のアプリコードは、制限環境で -v マウントするのでここでは持たない
WORKDIR /work
CMD ["sh"]

