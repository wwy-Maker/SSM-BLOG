<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑文章 - SSM 博客</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/css/bootstrap.min.css">
    <style>
        body { padding-top: 70px; background: #f5f5f5; }
        .edit-box { max-width: 800px; margin: 30px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    </style>
</head>
<body>

<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container">
        <div class="navbar-header">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SSM 博客</a>
        </div>
        <div class="navbar-collapse collapse">
            <ul class="nav navbar-nav navbar-right">
                <li><a href="${pageContext.request.contextPath}/article/${article.id}">返回文章</a></li>
                <li><a href="${pageContext.request.contextPath}/logout">退出</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="edit-box">
        <h3>编辑文章</h3>
        <hr>
        <form action="${pageContext.request.contextPath}/article/edit" method="post">
            <input type="hidden" name="id" value="${article.id}">
            <div class="form-group">
                <label>标题</label>
                <input type="text" name="title" class="form-control" value="${article.title}" required>
            </div>
            <div class="form-group">
                <label>内容（支持 Markdown 语法）</label>
                <textarea name="content" class="form-control" rows="15" required><c:out value="${article.content}"/></textarea>
            </div>
            <div class="form-group">
                <label>摘要（选填）</label>
                <input type="text" name="summary" class="form-control" value="${article.summary}">
            </div>
            <button type="submit" class="btn btn-primary">保存修改</button>
            <a href="${pageContext.request.contextPath}/article/${article.id}" class="btn btn-default">取消</a>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.4.1/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/js/bootstrap.min.js"></script>
</body>
</html>
