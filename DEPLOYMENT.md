# 安护评估｜一键部署指南

本项目是纯静态原型，使用 Node.js 内置 HTTP 服务器托管页面，不需要数据库，也不依赖第三方运行时包。仓库已提供 Docker 与 Compose 配置，克隆后可一键启动。

## 前置条件

- Docker Engine 24+ 或 Docker Desktop 4.x+
- Docker Compose v2（`docker compose version` 可用）

## 一键启动

### Linux / macOS

```bash
git clone https://github.com/cnspica/comprehensive-assessment-system.git
cd comprehensive-assessment-system
cp .env.example .env
bash deploy.sh
```

### Windows

```bat
git clone https://github.com/cnspica/comprehensive-assessment-system.git
cd comprehensive-assessment-system
copy .env.example .env
deploy.bat
```

启动后访问 <http://localhost:4173>。如需更换宿主机端口，修改 `.env` 中的 `PORT` 后重新执行部署脚本。

## 部署文件说明

| 文件 | 作用 |
|------|------|
| `Dockerfile` | 基于 `node:18-alpine` 的静态站点镜像 |
| `server.js` | 支持通过 `HOST` / `PORT` 环境变量配置监听地址与端口 |
| `docker-compose.yml` | 服务编排、端口映射与健康检查 |
| `deploy.sh` / `deploy.bat` | 一键构建启动脚本 |
| `Makefile` | `deploy/logs/status/down/test` 快捷命令 |
| `.env.example` | 宿主机端口配置模板 |
| `.github/workflows/docker-build.yml` | CI：单元测试、镜像构建与 HTTP 冒烟测试 |

## 本地开发

```bash
npm start      # http://127.0.0.1:4173
npm test       # 运行 node:test 测试
```

本地运行时服务器仍默认只监听 `127.0.0.1`；容器镜像中通过 `HOST=0.0.0.0` 允许外部访问。

## 常用操作

```bash
docker compose logs -f        # 查看日志
docker compose ps             # 查看状态
docker compose restart        # 重启
docker compose down           # 停止容器
git pull && bash deploy.sh    # 更新后重新部署
```

## 重要提醒

本项目是本地演示原型，**不要录入真实住户姓名、健康信息或其他个人数据**。表单数据仅保存在当前浏览器 `localStorage`，不会写入服务端。正式生产使用需另行设计认证、权限、加密、审计、备份与合规能力。
