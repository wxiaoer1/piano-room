# 琴房预约系统

琴房预约系统是一个面向高校琴房、练习室等公共空间的在线预约平台。系统提供学生端预约、管理员后台、琴房资源管理、预约记录管理、违约惩罚、数据统计、邮件通知等功能，支持前后端分离部署和 Nginx 反向代理。

## 功能特性

- 学生注册、登录、预约琴房、查看预约记录
- 琴房列表、琴房详情、可预约时段查询
- 即时预约机制，提交后立即锁定对应琴房和时段
- 管理员后台管理琴房、用户、预约记录和系统规则
- 预约取消、违约记录、封禁和解封机制
- 练琴时长统计、热门时段统计和预约趋势分析
- 邮件通知能力，可用于预约提醒或系统通知
- JWT 登录认证和权限控制
- Vue 3 前端、Spring Boot 后端、MySQL 数据库
- 支持 Nginx 部署和 Docker Compose 部署参考

## 技术栈

| 层级 | 技术 |
| --- | --- |
| 前端 | Vue 3、Vite、TypeScript、Element Plus、Pinia、Axios、ECharts |
| 后端 | Spring Boot 3、MyBatis、JWT、Maven |
| 数据库 | MySQL 8 |
| 部署 | Nginx、Docker Compose |

## 项目结构

```text
piano-room-java/
+-- music-booking-system/   # Spring Boot 后端项目
|   +-- src/main/java/com/bookingsystem/
|   +-- src/main/resources/
|   +-- db/
|   +-- docs/
|   +-- pom.xml
+-- piano-room-vue3/        # Vue 3 前端项目
|   +-- src/
|   +-- public/
|   +-- package.json
|   +-- vite.config.ts
+-- db/                     # 数据库初始化和迁移脚本
+-- docs/                   # 项目文档
+-- docker/                 # Docker / Nginx 部署参考
+-- nginx-1.28.0/           # Windows 本地 Nginx 配置参考
+-- docker-compose.yml
+-- .env.example
+-- README.md
```

## 环境要求

- JDK 17+
- Maven 3.8+
- Node.js 18+
- MySQL 8+
- Nginx 1.28+（可选）

## 配置说明

复制 `.env.example` 为 `.env`，并根据本机环境填写数据库、JWT、邮件和对象存储配置。不要把真实 `.env` 文件提交到仓库。

```text
DB_NAME=piano_room_booking
DB_USERNAME=root
DB_PASSWORD=
JWT_SECRET=change-this-to-a-long-random-secret
APP_PUBLIC_REGISTRATION_ENABLED=false
```

后端也支持通过环境变量读取配置，例如：

```yaml
spring:
  datasource:
    url: jdbc:mysql://${DB_HOST:localhost}:${DB_PORT:3306}/${DB_NAME:piano_room_booking}
    username: ${DB_USERNAME:root}
    password: ${DB_PASSWORD:}
```

## 数据库初始化

在 MySQL 中创建数据库并导入脚本：

```sql
CREATE DATABASE piano_room_booking CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE piano_room_booking;
SOURCE db/classroombookingdb.sql;
SOURCE db/piano_room_booking_incremental_migration.sql;
```

也可以使用 Navicat、DBeaver 或 DataGrip 依次导入 `db/` 目录下的 SQL 文件。

## 启动后端

```bash
cd music-booking-system
mvn clean package -DskipTests
java -jar target/classroom-booking-system-0.0.1-SNAPSHOT.jar
```

后端默认端口：

```text
http://localhost:8099
```

## 启动前端

```bash
cd piano-room-vue3
npm install
npm run dev
```

前端开发环境默认地址：

```text
http://localhost:5173
```

生产构建：

```bash
npm run build
```

构建产物输出到：

```text
piano-room-vue3/dist
```

## Nginx 部署

构建前端后，可以使用 Nginx 托管 `piano-room-vue3/dist`，并将 `/api` 请求代理到后端：

```nginx
server {
    listen 82;

    location / {
        root D:/GithubProject/Piano-room/piano-room-vue3/dist;
        index index.html;
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://localhost:8099/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 默认账号

如果导入的是项目自带示例数据，可以使用以下测试账号登录，具体账号以数据库脚本为准：

| 账号 | 角色 | 说明 |
| --- | --- | --- |
| student1 | 学生 | 学生端测试账号 |
| student2 | 学生 | 学生端测试账号 |
| admin1 | 管理员 | 后台管理账号 |
| superadmin | 超级管理员 | 最高权限账号 |

默认示例密码通常为：

```text
123456
```

## 安全说明

- `.env`、日志、构建产物、依赖目录不会提交到仓库。
- `.env.example` 只保留占位配置，不包含真实密码和密钥。
- 上线前请修改 `JWT_SECRET`、数据库密码、邮箱授权码和对象存储密钥。
- 如果使用邮件通知，请使用邮箱授权码，不要使用邮箱登录密码。

## 项目亮点

- 面向真实高校琴房预约场景，业务流程完整
- 前后端分离，接口结构清晰
- 管理端和学生端角色区分明确
- 支持预约规则、违约惩罚、数据统计等后台能力
- 可通过 Nginx 或 Docker Compose 进行部署
