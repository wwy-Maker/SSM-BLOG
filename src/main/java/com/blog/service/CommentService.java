package com.blog.service;

import com.blog.entity.Comment;
import java.util.List;

/**
 * 评论服务接口
 */
public interface CommentService {

    List<Comment> findByArticleId(Integer articleId);

    int addComment(Comment comment);

    int delete(Integer id, Integer userId);
}
