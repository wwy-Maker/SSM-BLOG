package com.blog.service.impl;

import com.blog.entity.Comment;
import com.blog.mapper.CommentMapper;
import com.blog.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 评论服务实现
 */
@Service
public class CommentServiceImpl implements CommentService {

    @Autowired
    private CommentMapper commentMapper;

    @Override
    public List<Comment> findByArticleId(Integer articleId) {
        return commentMapper.findByArticleId(articleId);
    }

    @Override
    public int addComment(Comment comment) {
        return commentMapper.insert(comment);
    }

    @Override
    public int delete(Integer id, Integer userId) {
        // 校验评论是否属于当前用户
        Comment comment = commentMapper.findById(id);
        if (comment != null && comment.getUserId().equals(userId)) {
            return commentMapper.delete(id);
        }
        return 0;
    }
}
