# Docker 部署说明

本文档说明如何使用 Docker Compose 启动琴房预约系统的 MySQL、后端服务和前端 Nginx 服务。

## 服务组成

- `mysql`：MySQL 8.0 数据库，首次启动时自动初始化 `piano_room_booking`
- `backend`：Spring Boot 后端服务，容器内端口 `8099`
- `frontend-nginx`：Nginx 前端服务，同时反向代理 `/api` 到后端

默认访问地址：

```text
前端入口：http://localhost:8080
MySQL 调试端口：localhost:3307
```

## 准备环境变量

在项目根目录复制环境变量示例：

```powershell
Copy-Item .env.example .env
```

然后根据本机情况修改 `.env`。至少需要确认：

```env
DB_NAME=piano_room_booking
DB_USERNAME=root
DB_PASSWORD=
MYSQL_ROOT_PASSWORD=
JWT_SECRET=change-this-to-a-long-random-secret
```

说明：

- `DB_PASSWORD` 需要和 `MYSQL_ROOT_PASSWORD` 保持一致。
- `JWT_SECRET` 在正式环境中必须替换为足够长、足够随机的字符串。
- 邮件和 OSS 配置不是首次启动必填项，不使用时可以留空。

## 启动服务

```powershell
docker compose up -d --build
```

查看服务状态：

```powershell
docker compose ps
```

查看日志：

```powershell
docker compose logs -f mysql
docker compose logs -f backend
docker compose logs -f frontend-nginx
```

## 数据库初始化规则

- MySQL 首次启动时会自动创建 `piano_room_booking`
- 初始化脚本会依次导入：
  - `db/classroombookingdb.sql`
  - `db/piano_room_booking_incremental_migration.sql`
- 数据库存储在 Docker volume `piano-room-mysql-data` 中
- 只要 volume 仍然存在，重启容器不会重复导入初始化脚本

如需彻底重置数据库：

```powershell
docker compose down -v
docker compose up -d --build
```

## 常用命令

停止服务：

```powershell
docker compose down
```

重新构建并启动：

```powershell
docker compose up -d --build
```

只重启后端：

```powershell
docker compose restart backend
```

查看后端实时日志：

```powershell
docker compose logs -f backend
```

## 端口说明

- `${APP_PORT}`：前端统一访问入口，默认 `8080`
- `${MYSQL_EXPOSE_PORT}`：本机调试 MySQL 的映射端口，默认 `3307`

如需修改端口，只需要修改根目录 `.env`：

```env
APP_PORT=9090
MYSQL_EXPOSE_PORT=3308
```

## 生产环境建议

- 修改 `.env` 中的 `JWT_SECRET`
- 不要在生产环境使用示例数据库密码
- 如需邮件通知，补全 `MAIL_*` 配置
- 如需 OSS 上传，补全 `ALIOSS_*` 配置
- 生产环境建议将 Nginx 放到 HTTPS 反向代理之后
