<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SSM 博客 - 首页</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/css/bootstrap.min.css">
    <style>
        body { padding-top: 70px; background: #f5f5f5; }
        .article-card {
            background: #fff; border-radius: 8px; padding: 20px; margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: transform 0.2s;
        }
        .article-card:hover { transform: translateY(-2px); box-shadow: 0 4px 16px rgba(0,0,0,0.12); }
        .article-card h3 { margin-top: 0; }
        .article-card h3 a { color: #333; text-decoration: none; }
        .article-card h3 a:hover { color: #337ab7; }
        .article-meta { color: #999; font-size: 13px; margin-top: 10px; }
        .article-meta span { margin-right: 15px; }
        .summary { color: #666; margin: 10px 0; line-height: 1.6; }
        .navbar-brand { font-weight: bold; }
    </style>
</head>
<body>

<!-- 导航栏 -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container">
        <div class="navbar-header">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SSM 博客</a>
        </div>
        <div class="navbar-collapse collapse">
            <form class="navbar-form navbar-left" action="${pageContext.request.contextPath}/" method="get">
                <div class="form-group">
                    <input type="text" class="form-control" name="keyword" placeholder="搜索文章..." value="${keyword}">
                </div>
                <button type="submit" class="btn btn-default">搜索</button>
            </form>
            <ul class="nav navbar-nav navbar-right">
                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <li><a href="${pageContext.request.contextPath}/article/write"><span class="glyphicon glyphicon-edit"></span> 写文章</a></li>
                        <li><a href="#">${sessionScope.user.username}</a></li>
                        <li><a href="${pageContext.request.contextPath}/logout">退出</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${pageContext.request.contextPath}/login">登录</a></li>
                        <li><a href="${pageContext.request.contextPath}/register">注册</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- 文章列表 -->
<div class="container">
    <c:if test="${keyword != null}">
        <h4>搜索 "<strong><c:out value="${keyword}"/></strong>" 的结果：</h4>
        <hr>
    </c:if>

    <c:forEach items="${articles}" var="article">
        <div class="article-card">
            <h3><a href="${pageContext.request.contextPath}/article/${article.id}">${article.title}</a></h3>
            <p class="summary">${article.summary}</p>
            <div class="article-meta">
                <span><span class="glyphicon glyphicon-user"></span> ${article.authorName}</span>
                <span><span class="glyphicon glyphicon-time"></span> <fmt:formatDate value="${article.createTime}" pattern="yyyy-MM-dd HH:mm"/></span>
                <span><span class="glyphicon glyphicon-eye-open"></span> ${article.viewCount} 次阅读</span>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty articles}">
        <div class="text-center" style="padding: 60px 0; color: #999;">
            <h3>还没有文章</h3>
            <c:if test="${sessionScope.user != null}">
                <p><a href="${pageContext.request.contextPath}/article/write" class="btn btn-primary">写第一篇文章</a></p>
            </c:if>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.4.1/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/js/bootstrap.min.js"></script>
</body>
</html>
