package com.blog.mapper;

import com.blog.entity.Comment;
import java.util.List;

/**
 * 评论 Mapper
 */
public interface CommentMapper {

    /**
     * 根据文章ID查询评论
     */
    List<Comment> findByArticleId(Integer articleId);

    /**
     * 新增评论
     */
    int insert(Comment comment);

    /**
     * 根据ID查询评论
     */
    Comment findById(Integer id);

    /**
     * 删除评论
     */
    int delete(Integer id);
}
