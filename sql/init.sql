-- ============================================
-- SSM 简易博客系统 - 数据库脚本
-- ============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS ssm_blog DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE ssm_blog;

-- ----------------------------
-- 用户表
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码（MD5加密）',
  `nickname` VARCHAR(50) DEFAULT NULL COMMENT '昵称',
  `avatar` VARCHAR(255) DEFAULT 'default.png' COMMENT '头像',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 文章表
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '文章ID',
  `title` VARCHAR(100) NOT NULL COMMENT '标题',
  `content` TEXT NOT NULL COMMENT '内容',
  `summary` VARCHAR(500) DEFAULT NULL COMMENT '摘要',
  `user_id` INT NOT NULL COMMENT '作者ID',
  `view_count` INT DEFAULT 0 COMMENT '浏览次数',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  FOREIGN KEY (`user_id`) REFERENCES `user`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文章表';

-- ----------------------------
-- 评论表
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '评论ID',
  `content` VARCHAR(1000) NOT NULL COMMENT '评论内容',
  `user_id` INT NOT NULL COMMENT '评论者ID',
  `article_id` INT NOT NULL COMMENT '文章ID',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
  FOREIGN KEY (`user_id`) REFERENCES `user`(`id`),
  FOREIGN KEY (`article_id`) REFERENCES `article`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评论表';

-- ----------------------------
-- 测试数据（可选）
-- ----------------------------
INSERT INTO `user` (`username`, `password`, `nickname`) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员'),
('test', 'e10adc3949ba59abbe56e057f20f883e', '测试用户');

INSERT INTO `article` (`title`, `content`, `summary`, `user_id`) VALUES
('欢迎来到我的博客', '这是我的第一篇博客文章，欢迎大家来交流和讨论！\n\n## 关于我\n\n我是一个热爱编程的学生，正在学习Java框架技术。\n\n## 本博客的功能\n\n- 用户可以注册和登录\n- 发表自己的文章\n- 查看别人的文章\n- 在文章下评论交流', '第一篇博客文章', 1),
('Spring框架入门指南', '## 什么是Spring\n\nSpring是一个开源的Java开发框架，它的核心特点是：\n\n1. **IoC（控制反转）**：把对象的创建和管理交给Spring容器\n2. **AOP（面向切面编程）**：把横切关注点（如日志、事务）从业务代码中分离\n\n## Spring MVC\n\nSpring MVC是Spring框架的一个模块，用于构建Web应用：\n\n- DispatcherServlet 是核心\n- Controller 处理请求\n- ViewResolver 解析视图\n\n## MyBatis\n\nMyBatis是一个优秀的持久层框架，它支持：\n\n- SQL 与 Java 代码分离\n- 动态 SQL\n- 自动映射结果集', 'Spring框架的基础知识介绍', 1);
