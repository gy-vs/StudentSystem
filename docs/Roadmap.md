# 学生管理系统 - 开发路线图

## 项目信息
- **项目名称**: student-management
- **技术栈**: SSM (Spring 5.3.36 + Spring MVC + MyBatis 3.5.1)
- **启动方式**: `docker compose up`
- **访问地址**: `http://localhost:8080/student-management`

---

## 开发阶段

### Phase 1: 项目初始化与基础架构 ✅
- [x] P1-01: 创建Maven项目结构 (backend)
- [x] P1-02: 配置pom.xml依赖管理
- [x] P1-03: 配置Spring核心配置 (applicationContext.xml)
- [x] P1-04: 配置Spring MVC配置 (spring-mvc.xml)
- [x] P1-05: 配置web.xml
- [x] P1-06: 创建数据库连接配置 (db.properties)

### Phase 2: 数据库设计与MyBatis配置 ✅
- [x] P2-01: 设计数据库表结构 (init.sql)
- [x] P2-02: 配置MyBatis核心配置 (mybatis-config.xml)
- [x] P2-03: 配置Spring整合MyBatis
- [x] P2-04: 创建实体类 (Entity)

### Phase 3: 用户认证模块 ✅
- [x] P3-01: 创建User实体类
- [x] P3-02: 创建UserMapper接口与XML
- [x] P3-03: 创建UserService接口与实现
- [x] P3-04: 创建LoginController
- [x] P3-05: 创建登录拦截器 (LoginInterceptor)
- [x] P3-06: 创建登录页面 (login.jsp)

### Phase 4: 学生管理模块 ✅
- [x] P4-01: 创建Student实体类
- [x] P4-02: 创建StudentMapper接口与XML (CRUD)
- [x] P4-03: 创建StudentService接口与实现
- [x] P4-04: 创建StudentController (RESTful API)
- [x] P4-05: 创建学生管理前端页面

### Phase 5: 课程管理模块 ✅
- [x] P5-01: 创建Course实体类
- [x] P5-02: 创建CourseMapper接口与XML (CRUD)
- [x] P5-03: 创建CourseService接口与实现
- [x] P5-04: 创建CourseController (RESTful API)
- [x] P5-05: 创建课程管理前端页面

### Phase 6: 成绩管理模块 ✅
- [x] P6-01: 创建Score实体类
- [x] P6-02: 创建ScoreMapper接口与XML (CRUD)
- [x] P6-03: 创建ScoreService接口与实现
- [x] P6-04: 创建ScoreController (RESTful API)
- [x] P6-05: 创建成绩管理前端页面

### Phase 7: 教师管理模块 ✅
- [x] P7-01: 创建Teacher实体类
- [x] P7-02: 创建TeacherMapper接口与XML (CRUD)
- [x] P7-03: 创建TeacherService接口与实现
- [x] P7-04: 创建TeacherController (RESTful API)
- [x] P7-05: 创建教师管理前端页面

### Phase 8: 前端整合与美化 ✅
- [x] P8-01: 创建主页面框架 (index.jsp)
- [x] P8-02: 实现Tab页签切换
- [x] P8-03: 统一样式优化 (Bootstrap 5)
- [x] P8-04: 添加操作反馈 (Toast提示)
- [x] P8-05: 表单验证与错误处理

### Phase 9: Docker化与部署 ✅
- [x] P9-01: 创建Tomcat Dockerfile
- [x] P9-02: 配置docker-compose.yml
- [x] P9-03: 数据库初始化脚本集成
- [x] P9-04: Maven构建验证
- [x] P9-05: 编写README文档

---

## 项目结构

```
student-management/
├── backend/                          # 后端SSM项目
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/
│   │       │       └── student/
│   │       │           ├── controller/    # 控制器
│   │       │           ├── service/       # 业务层
│   │       │           │   └── impl/
│   │       │           ├── mapper/        # MyBatis接口
│   │       │           ├── entity/        # 实体类
│   │       │           ├── interceptor/   # 拦截器
│   │       │           └── util/          # 工具类
│   │       ├── resources/
│   │       │   ├── mapper/               # MyBatis XML
│   │       │   ├── spring/               # Spring配置
│   │       │   ├── db.properties         # 数据库配置
│   │       │   └── mybatis-config.xml    # MyBatis配置
│   │       └── webapp/
│   │           ├── WEB-INF/
│   │           │   ├── views/            # JSP页面
│   │           │   └── web.xml
│   │           └── static/
│   │               ├── css/
│   │               ├── js/
│   │               └── images/
│   └── pom.xml
├── docker/
│   ├── mysql/
│   │   └── init.sql                      # 数据库初始化
│   └── tomcat/
│       └── Dockerfile
├── docs/
│   ├── Requirements.md
│   ├── Roadmap.md
│   └── DesignSpec.md
├── docker-compose.yml
├── .gitignore
└── README.md
```

---

## 数据库表设计

### sys_user (系统用户表)
```sql
CREATE TABLE sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    real_name VARCHAR(50),
    role VARCHAR(20) DEFAULT 'admin',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### student (学生表)
```sql
CREATE TABLE student (
    student_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL,
    age INT,
    class_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### teacher (教师表)
```sql
CREATE TABLE teacher (
    teacher_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL,
    title VARCHAR(50),
    department VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### course (课程表)
```sql
CREATE TABLE course (
    course_id VARCHAR(20) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credit DECIMAL(3,1) NOT NULL,
    hours INT NOT NULL,
    teacher_id VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);
```

### score (成绩表)
```sql
CREATE TABLE score (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(20) NOT NULL,
    course_id VARCHAR(20) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    UNIQUE KEY uk_student_course_semester (student_id, course_id, semester)
);
```

---

## 版本记录

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0 | 2026-02-23 | 初始路线图 |
| v1.1 | 2026-02-23 | 全部开发完成 |
