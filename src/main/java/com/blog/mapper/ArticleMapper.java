package com.blog.mapper;

import com.blog.entity.Article;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 文章 Mapper
 */
public interface ArticleMapper {

    /**
     * 查询所有文章（按时间倒序）
     */
    List<Article> findAll();

    /**
     * 根据用户ID查询文章
     */
    List<Article> findByUserId(Integer userId);

    /**
     * 根据ID查询文章
     */
    Article findById(Integer id);

    /**
     * 新增文章
     */
    int insert(Article article);

    /**
     * 更新文章
     */
    int update(Article article);

    /**
     * 删除文章
     */
    int delete(Integer id);

    /**
     * 增加浏览次数
     */
    int incrementViewCount(Integer id);

    /**
     * 关键字搜索（标题模糊匹配）
     */
    List<Article> searchByKeyword(@Param("keyword") String keyword);
}
