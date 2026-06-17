package com.blog.controller;

import com.blog.entity.Article;
import com.blog.entity.Comment;
import com.blog.entity.User;
import com.blog.service.ArticleService;
import com.blog.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 文章控制器
 */
@Controller
public class ArticleController {

    @Autowired
    private ArticleService articleService;

    @Autowired
    private CommentService commentService;

    /**
     * 首页 - 文章列表
     */
    @GetMapping("/")
    public String index(Model model, @RequestParam(required = false) String keyword) {
        List<Article> articles;
        if (keyword != null && !keyword.trim().isEmpty()) {
            articles = articleService.search(keyword);
            model.addAttribute("keyword", keyword);
        } else {
            articles = articleService.findAll();
        }
        model.addAttribute("articles", articles);
        return "index";
    }

    /**
     * 写文章页面
     */
    @GetMapping("/article/write")
    public String writePage(HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        return "write";
    }

    /**
     * 发布文章
     */
    @PostMapping("/article/write")
    public String publish(Article article, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        article.setUserId(user.getId());
        articleService.publish(article);
        return "redirect:/";
    }

    /**
     * 文章详情页
     */
    @GetMapping("/article/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        Article article = articleService.findById(id);
        if (article == null) {
            return "redirect:/";
        }
        List<Comment> comments = commentService.findByArticleId(id);
        model.addAttribute("article", article);
        model.addAttribute("comments", comments);
        return "detail";
    }

    /**
     * 编辑文章页面
     */
    @GetMapping("/article/edit/{id}")
    public String editPage(@PathVariable Integer id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Article article = articleService.findById(id);
        if (article == null || !article.getUserId().equals(user.getId())) {
            return "redirect:/";
        }
        model.addAttribute("article", article);
        return "edit";
    }

    /**
     * 更新文章
     */
    @PostMapping("/article/edit")
    public String edit(Article article, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        // 校验文章是否属于当前用户，防止越权修改
        Article existing = articleService.findById(article.getId());
        if (existing == null || !existing.getUserId().equals(user.getId())) {
            return "redirect:/";
        }
        article.setUserId(user.getId());
        articleService.update(article);
        return "redirect:/article/" + article.getId();
    }

    /**
     * 删除文章
     */
    @PostMapping("/article/delete/{id}")
    public String delete(@PathVariable Integer id, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        articleService.delete(id, user.getId());
        return "redirect:/";
    }

    /**
     * 发表评论
     */
    @PostMapping("/comment/add")
    public String addComment(Integer articleId, String content, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || content == null || content.trim().isEmpty()) {
            return "redirect:/article/" + articleId;
        }
        Comment comment = new Comment();
        comment.setArticleId(articleId);
        comment.setUserId(user.getId());
        comment.setContent(content);
        commentService.addComment(comment);
        return "redirect:/article/" + articleId;
    }
}
