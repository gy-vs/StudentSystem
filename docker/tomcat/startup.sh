#!/bin/bash

echo "========================================"
echo "  学生管理系统 - 启动中..."
echo "========================================"
echo ""
echo "  等待应用部署..."

# 启动 Tomcat（后台）
catalina.sh start

# 等待 WAR 包解压完成
sleep 5

# 检查应用是否部署成功
MAX_WAIT=60
WAITED=0
while [ $WAITED -lt $MAX_WAIT ]; do
    if [ -d "/usr/local/tomcat/webapps/student-management" ]; then
        echo ""
        echo "========================================"
        echo "  ✓ Startup Success!"
        echo "========================================"
        echo ""
        echo "  访问地址:"
        echo "    Frontend: http://localhost:8080/student-management"
        echo ""
        echo "  默认账号:"
        echo "    用户名: admin"
        echo "    密码: admin123"
        echo ""
        echo "========================================"
        break
    fi
    sleep 2
    WAITED=$((WAITED + 2))
done

# 保持容器运行，输出日志
tail -f /usr/local/tomcat/logs/catalina.out
