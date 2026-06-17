package com.blog.service.impl;

import com.blog.entity.Article;
import com.blog.mapper.ArticleMapper;
import com.blog.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 文章服务实现
 */
@Service
public class ArticleServiceImpl implements ArticleService {

    @Autowired
    private ArticleMapper articleMapper;

    @Override
    public List<Article> findAll() {
        return articleMapper.findAll();
    }

    @Override
    public List<Article> findByUserId(Integer userId) {
        return articleMapper.findByUserId(userId);
    }

    @Override
    public Article findById(Integer id) {
        // 浏览次数 +1
        articleMapper.incrementViewCount(id);
        return articleMapper.findById(id);
    }

    @Override
    public int publish(Article article) {
        // 自动生成摘要（取内容前100字）
        if (article.getSummary() == null || article.getSummary().trim().isEmpty()) {
            String content = article.getContent();
            article.setSummary(content.length() > 100 ? content.substring(0, 100) + "..." : content);
        }
        return articleMapper.insert(article);
    }

    @Override
    public int update(Article article) {
        return articleMapper.update(article);
    }

    @Override
    public int delete(Integer id, Integer userId) {
        Article article = articleMapper.findById(id);
        // 只能删除自己的文章
        if (article != null && article.getUserId().equals(userId)) {
            return articleMapper.delete(id);
        }
        return 0;
    }

    @Override
    public List<Article> search(String keyword) {
        return articleMapper.searchByKeyword(keyword);
    }
}
