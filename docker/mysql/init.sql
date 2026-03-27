-- 学生管理系统数据库初始化脚本
-- Database: student_management

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 创建数据库(如果不存在)
CREATE DATABASE IF NOT EXISTS student_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE student_management;

-- ----------------------------
-- 系统用户表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `password` VARCHAR(100) NOT NULL COMMENT '密码(MD5加密)',
    `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名',
    `role` VARCHAR(20) DEFAULT 'admin' COMMENT '角色',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统用户表';

-- 插入默认管理员 (密码: admin123 -> MD5: 0192023a7bbd73250516f069df18b500)
INSERT INTO `sys_user` (`username`, `password`, `real_name`, `role`) VALUES
('admin', '0192023a7bbd73250516f069df18b500', '系统管理员', 'admin');

-- ----------------------------
-- 教师信息表
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher` (
    `teacher_id` VARCHAR(20) NOT NULL COMMENT '教师工号',
    `name` VARCHAR(50) NOT NULL COMMENT '姓名',
    `gender` CHAR(1) NOT NULL COMMENT '性别(M/F)',
    `title` VARCHAR(50) DEFAULT NULL COMMENT '职称',
    `department` VARCHAR(100) NOT NULL COMMENT '院系',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '电话',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='教师信息表';

-- 插入示例教师数据
INSERT INTO `teacher` (`teacher_id`, `name`, `gender`, `title`, `department`, `phone`) VALUES
('T001', '张明', 'M', '教授', '计算机科学与技术学院', '13800138001'),
('T002', '李华', 'F', '副教授', '计算机科学与技术学院', '13800138002'),
('T003', '王芳', 'F', '讲师', '软件工程学院', '13800138003'),
('T004', '刘强', 'M', '教授', '信息工程学院', '13800138004'),
('T005', '陈静', 'F', '副教授', '数学学院', '13800138005');

-- ----------------------------
-- 学生信息表
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student` (
    `student_id` VARCHAR(20) NOT NULL COMMENT '学号',
    `name` VARCHAR(50) NOT NULL COMMENT '姓名',
    `gender` CHAR(1) NOT NULL COMMENT '性别(M/F)',
    `age` INT DEFAULT NULL COMMENT '年龄',
    `class_name` VARCHAR(50) NOT NULL COMMENT '班级',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '电话',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学生信息表';

-- 插入示例学生数据
INSERT INTO `student` (`student_id`, `name`, `gender`, `age`, `class_name`, `phone`, `email`) VALUES
('2024001', '张伟', 'M', 20, '计算机2401班', '15900000001', 'zhangwei@student.edu'),
('2024002', '李娜', 'F', 19, '计算机2401班', '15900000002', 'lina@student.edu'),
('2024003', '王磊', 'M', 21, '计算机2402班', '15900000003', 'wanglei@student.edu'),
('2024004', '刘洋', 'F', 20, '软件2401班', '15900000004', 'liuyang@student.edu'),
('2024005', '陈浩', 'M', 19, '软件2401班', '15900000005', 'chenhao@student.edu'),
('2024006', '杨柳', 'F', 20, '信息2401班', '15900000006', 'yangliu@student.edu'),
('2024007', '赵鹏', 'M', 21, '信息2401班', '15900000007', 'zhaopeng@student.edu'),
('2024008', '黄涛', 'M', 20, '计算机2402班', '15900000008', 'huangtao@student.edu');

-- ----------------------------
-- 课程信息表
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course` (
    `course_id` VARCHAR(20) NOT NULL COMMENT '课程编号',
    `course_name` VARCHAR(100) NOT NULL COMMENT '课程名称',
    `credit` DECIMAL(3,1) NOT NULL COMMENT '学分',
    `hours` INT NOT NULL COMMENT '学时',
    `teacher_id` VARCHAR(20) DEFAULT NULL COMMENT '授课教师ID',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`course_id`),
    KEY `fk_course_teacher` (`teacher_id`),
    CONSTRAINT `fk_course_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='课程信息表';

-- 插入示例课程数据
INSERT INTO `course` (`course_id`, `course_name`, `credit`, `hours`, `teacher_id`) VALUES
('C001', 'Java程序设计', 4.0, 64, 'T001'),
('C002', '数据结构与算法', 3.5, 56, 'T002'),
('C003', '数据库原理', 3.0, 48, 'T001'),
('C004', '计算机网络', 3.0, 48, 'T003'),
('C005', '操作系统', 3.5, 56, 'T004'),
('C006', '高等数学', 4.0, 64, 'T005'),
('C007', '线性代数', 2.5, 40, 'T005');

-- ----------------------------
-- 成绩信息表
-- ----------------------------
DROP TABLE IF EXISTS `score`;
CREATE TABLE `score` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `student_id` VARCHAR(20) NOT NULL COMMENT '学生ID',
    `course_id` VARCHAR(20) NOT NULL COMMENT '课程ID',
    `score` DECIMAL(5,2) NOT NULL COMMENT '成绩',
    `semester` VARCHAR(20) NOT NULL COMMENT '学期',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_student_course_semester` (`student_id`, `course_id`, `semester`),
    KEY `fk_score_student` (`student_id`),
    KEY `fk_score_course` (`course_id`),
    CONSTRAINT `fk_score_student` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_score_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='成绩信息表';

-- 插入示例成绩数据
INSERT INTO `score` (`student_id`, `course_id`, `score`, `semester`) VALUES
('2024001', 'C001', 92.5, '2024-2025-1'),
('2024001', 'C002', 88.0, '2024-2025-1'),
('2024001', 'C006', 85.5, '2024-2025-1'),
('2024002', 'C001', 95.0, '2024-2025-1'),
('2024002', 'C002', 91.5, '2024-2025-1'),
('2024003', 'C001', 78.0, '2024-2025-1'),
('2024003', 'C003', 82.5, '2024-2025-1'),
('2024004', 'C001', 88.5, '2024-2025-1'),
('2024004', 'C004', 90.0, '2024-2025-1'),
('2024005', 'C002', 76.5, '2024-2025-1'),
('2024005', 'C005', 84.0, '2024-2025-1');

SET FOREIGN_KEY_CHECKS = 1;

-- 打印初始化完成信息
SELECT '========================================' AS '';
SELECT '  学生管理系统数据库初始化完成!' AS 'Message';
SELECT '  Database: student_management' AS 'Info';
SELECT '  默认账号: admin / admin123' AS 'Account';
SELECT '========================================' AS '';
