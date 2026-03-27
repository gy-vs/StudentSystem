# ============================================
# Stage 1: Maven 构建 WAR 包
# ============================================
FROM maven:3.8.8-eclipse-temurin-8 AS builder

WORKDIR /build

# 先复制 pom.xml 利用 Docker 缓存依赖层
COPY backend/pom.xml .
RUN mvn dependency:go-offline -B

# 复制源码并构建
COPY backend/src ./src
RUN mvn clean package -DskipTests -B

# ============================================
# Stage 2: Tomcat 运行时
# ============================================
FROM tomcat:9.0-jdk8-openjdk

LABEL maintainer="Student Management System"
LABEL version="1.0.0"
LABEL description="学生管理系统 - SSM框架实现"

# 删除默认应用
RUN rm -rf /usr/local/tomcat/webapps/*

# 设置时区
ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# 配置Tomcat
COPY docker/tomcat/server.xml /usr/local/tomcat/conf/server.xml

# 复制启动脚本
COPY docker/tomcat/startup.sh /usr/local/tomcat/bin/startup.sh
RUN chmod +x /usr/local/tomcat/bin/startup.sh

# 从构建阶段复制 WAR 包
COPY --from=builder /build/target/student-management.war /usr/local/tomcat/webapps/student-management.war

# 暴露端口
EXPOSE 8080

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8080/student-management/login || exit 1

# 启动Tomcat
CMD ["/usr/local/tomcat/bin/startup.sh"]
