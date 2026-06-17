<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${article.title} - SSM 博客</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/css/bootstrap.min.css">
    <style>
        body { padding-top: 70px; background: #f5f5f5; }
        .article-detail { max-width: 800px; margin: 30px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .article-detail h1 { font-size: 28px; margin-top: 0; }
        .article-content { margin: 25px 0; line-height: 1.8; font-size: 16px; color: #333; }
        .article-content p { margin-bottom: 15px; }
        .comments-section { margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee; }
        .comment-item { padding: 12px 0; border-bottom: 1px solid #f0f0f0; }
        .comment-item:last-child { border-bottom: none; }
        .comment-user { color: #337ab7; font-weight: bold; }
        .comment-time { color: #999; font-size: 12px; }
        .comment-content { margin-top: 5px; color: #555; }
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
                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <c:if test="${sessionScope.user.id == article.userId}">
                            <li><a href="${pageContext.request.contextPath}/article/edit/${article.id}">编辑</a></li>
                            <li>
                                <form action="${pageContext.request.contextPath}/article/delete/${article.id}" method="post" style="display:inline;" onsubmit="return confirm('确定删除这篇文章吗？')">
                                    <button type="submit" style="background:none;border:none;padding:10px 15px;color:#d9534f;cursor:pointer;">删除</button>
                                </form>
                            </li>
                        </c:if>
                        <li><a href="${pageContext.request.contextPath}/article/write">写文章</a></li>
                        <li><a href="${pageContext.request.contextPath}/logout">退出</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${pageContext.request.contextPath}/login">登录</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="article-detail">
        <h1>${article.title}</h1>
        <div class="article-meta" style="color: #999; font-size: 13px; margin-bottom: 20px;">
            <span><span class="glyphicon glyphicon-user"></span> ${article.authorName}</span>
            <span><span class="glyphicon glyphicon-time"></span> <fmt:formatDate value="${article.createTime}" pattern="yyyy-MM-dd HH:mm"/></span>
            <span><span class="glyphicon glyphicon-eye-open"></span> ${article.viewCount} 次阅读</span>
        </div>

        <div class="article-content">
            <c:out value="${article.content}" escapeXml="false"/>
        </div>

        <!-- 评论区域 -->
        <div class="comments-section">
            <h4>评论 (${comments.size()})</h4>

            <c:forEach items="${comments}" var="comment">
                <div class="comment-item">
                    <div>
                        <span class="comment-user">${comment.username}</span>
                        <span class="comment-time"><fmt:formatDate value="${comment.createTime}" pattern="yyyy-MM-dd HH:mm"/></span>
                    </div>
                    <div class="comment-content"><c:out value="${comment.content}"/></div>
                </div>
            </c:forEach>

            <c:if test="${sessionScope.user != null}">
                <form action="${pageContext.request.contextPath}/comment/add" method="post" style="margin-top: 20px;">
                    <input type="hidden" name="articleId" value="${article.id}">
                    <div class="form-group">
                        <textarea name="content" class="form-control" rows="3" placeholder="写下你的评论..." required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary btn-sm">发表评论</button>
                </form>
            </c:if>
            <c:if test="${sessionScope.user == null}">
                <p style="margin-top: 20px; color: #999;">请 <a href="${pageContext.request.contextPath}/login">登录</a> 后发表评论</p>
            </c:if>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.4.1/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/js/bootstrap.min.js"></script>
</body>
</html>
