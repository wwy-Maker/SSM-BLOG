package com.blog.entity;

import java.util.Date;

/**
 * 评论实体类
 */
public class Comment {
    private Integer id;
    private String content;
    private Integer userId;
    private Integer articleId;
    private Date createTime;

    // 关联属性（非数据库字段）
    private String username;

    public Comment() {}

    // Getter 和 Setter
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }

    public Integer getArticleId() { return articleId; }
    public void setArticleId(Integer articleId) { this.articleId = articleId; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}
