package com.blog.service;

import com.blog.entity.Article;
import java.util.List;

/**
 * 文章服务接口
 */
public interface ArticleService {

    List<Article> findAll();

    List<Article> findByUserId(Integer userId);

    Article findById(Integer id);

    int publish(Article article);

    int update(Article article);

    int delete(Integer id, Integer userId);

    List<Article> search(String keyword);
}
