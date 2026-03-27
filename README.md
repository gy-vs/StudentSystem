# 学生管理系统 (Student Management System)

基于 SSM 框架（Spring + Spring MVC + MyBatis）的学生管理系统，提供学生、课程、成绩、教师信息的全生命周期管理能力。

## 🚀 快速启动

### 一键部署（Docker）

```bash
# 克隆项目
git clone <repository-url>
cd label-02536-main

# 一键启动（WAR 包在容器内自动构建）
docker compose up -d

# 查看启动日志
docker logs -f student-tomcat
```

> 首次启动会在容器内执行 Maven 构建，需要等待约 2-3 分钟下载依赖。后续启动会利用 Docker 缓存加速。

### 访问系统

| 入口 | 地址 |
|------|------|
| **前端页面** | http://localhost:8080/student-management |
| **登录账号** | admin / admin123 |

### 停止服务

```bash
# 停止服务（保留数据）
docker compose down

# 停止服务并清除数据
docker compose down -v
```

## 📋 技术栈

| 组件 | 版本 | 说明 |
|------|------|------|
| JDK | 1.8 | Java 运行环境 |
| MySQL | 8.0.26 | 关系型数据库 |
| Tomcat | 9.0 | Web 容器 |
| Maven | 3.8.8+ | 构建工具 |
| Spring | 5.3.36 | IoC/AOP 框架 |
| MyBatis | 3.5.1 | ORM 框架 |
| Tailwind CSS | 3.x | CSS 框架 |

## 🏗️ 项目结构

```
label-02536/
├── backend/                      # 后端 SSM 项目
│   ├── src/main/java/           # Java 源码
│   │   └── com/student/
│   │       ├── controller/      # 控制层 (REST API)
│   │       ├── service/         # 业务层
│   │       ├── mapper/          # 数据访问层
│   │       ├── entity/          # 实体类
│   │       ├── dto/             # 数据传输对象
│   │       ├── interceptor/     # 拦截器
│   │       └── config/          # 配置类
│   ├── src/main/resources/      # 配置文件
│   │   ├── spring/              # Spring 配置
│   │   ├── mybatis/             # MyBatis 配置
│   │   └── db.properties        # 数据库配置
│   └── src/main/webapp/         # Web 资源
│       └── WEB-INF/views/       # JSP 视图
├── docker/                       # Docker 配置
│   ├── mysql/init.sql           # 数据库初始化脚本
│   └── tomcat/
│       ├── Dockerfile           # Tomcat 镜像配置
│       ├── server.xml           # Tomcat 服务配置
│       └── startup.sh           # 启动脚本
├── docs/                         # 项目文档
│   ├── Requirements.md          # 需求规格说明
│   └── SelfTestReport.md        # 自测报告
└── docker-compose.yml            # 容器编排配置
```

## 📦 功能模块

| 模块 | 功能 | API 前缀 |
|------|------|----------|
| 用户认证 | 登录/退出/Session 管理 | `/login`, `/logout` |
| 学生管理 | 学生信息 CRUD、搜索、分页 | `/api/student` |
| 课程管理 | 课程信息 CRUD、搜索、分页 | `/api/course` |
| 成绩管理 | 成绩录入、修改、查询 | `/api/score` |
| 教师管理 | 教师信息 CRUD、搜索、分页 | `/api/teacher` |

## 🐳 Docker 服务

| 服务 | 容器名 | 端口 | 说明 |
|------|--------|------|------|
| MySQL | student-mysql | 3306 | 数据库服务 |
| Tomcat | student-tomcat | 8080 | Web 应用服务 |

### 数据库连接信息

```
Host: localhost (容器内: student-mysql)
Port: 3306
Database: student_management
Username: student
Password: student123
```

## 📝 开发说明

### 代码修改后重新部署

```bash
# 重新构建镜像并启动（--build 强制重新构建）
docker compose up -d --build
```

### 重置数据库

```bash
# 删除数据卷并重新创建
docker compose down -v && docker compose up -d
```

### 查看日志

```bash
# Tomcat 日志
docker logs -f student-tomcat

# MySQL 日志
docker logs -f student-mysql
```

### 本地开发环境配置

1. 安装 JDK 1.8
2. 安装 Maven 3.8.8+
3. 安装 MySQL 8.0.26
4. 导入数据库脚本 `docker/mysql/init.sql`
5. 修改 `backend/src/main/resources/db.properties` 中的数据库连接配置

## 📊 数据库表结构

| 表名 | 说明 | 主键 |
|------|------|------|
| sys_user | 系统用户表 | id |
| student | 学生信息表 | student_id |
| teacher | 教师信息表 | teacher_id |
| course | 课程信息表 | course_id |
| score | 成绩记录表 | id |

## 📄 License

MIT License

---

**版本**: v1.0.0 | **更新日期**: 2026-02-23
