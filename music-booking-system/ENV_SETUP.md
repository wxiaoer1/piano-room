# 后端环境变量配置说明

本项目通过环境变量管理数据库、JWT、邮箱和对象存储等运行配置，避免把真实密码或密钥写入仓库。

## 必填配置

```bash
DB_HOST=localhost
DB_PORT=3306
DB_NAME=piano_room_booking
DB_USERNAME=root
DB_PASSWORD=your-database-password
JWT_SECRET=replace-with-a-strong-random-secret-at-least-32-chars
```

## 可选配置

```bash
MAIL_HOST=smtp.163.com
MAIL_PORT=25
MAIL_USERNAME=
MAIL_PASSWORD=

ALIOSS_ENDPOINT=
ALIOSS_ACCESS_KEY_ID=
ALIOSS_ACCESS_KEY_SECRET=
ALIOSS_BUCKET_NAME=
```

## Windows 示例

```cmd
set DB_HOST=localhost
set DB_PORT=3306
set DB_NAME=piano_room_booking
set DB_USERNAME=root
set DB_PASSWORD=your-database-password
set JWT_SECRET=replace-with-a-strong-random-secret-at-least-32-chars
mvn spring-boot:run
```

## PowerShell 示例

```powershell
$env:DB_HOST="localhost"
$env:DB_PORT="3306"
$env:DB_NAME="piano_room_booking"
$env:DB_USERNAME="root"
$env:DB_PASSWORD="your-database-password"
$env:JWT_SECRET="replace-with-a-strong-random-secret-at-least-32-chars"
mvn spring-boot:run
```

## Linux / macOS 示例

```bash
export DB_HOST=localhost
export DB_PORT=3306
export DB_NAME=piano_room_booking
export DB_USERNAME=root
export DB_PASSWORD=your-database-password
export JWT_SECRET=replace-with-a-strong-random-secret-at-least-32-chars
mvn spring-boot:run
```

## 注意事项

- `application.yml` 只保留环境变量占位符，可以提交到 GitHub。
- 本地私有配置建议写入 `.env` 或 `application-local.yml`，这些文件不会提交。
- `JWT_SECRET` 至少需要 32 位，生产环境请使用随机生成的高强度字符串。
- 邮箱授权码、数据库密码、对象存储密钥不要写死在代码或文档中。
