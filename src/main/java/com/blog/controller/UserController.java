package com.blog.controller;

import com.blog.entity.User;
import com.blog.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpSession;

/**
 * 用户控制器
 */
@Controller
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 注册页面
     */
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    /**
     * 登录页面
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    /**
     * 处理注册
     */
    @PostMapping("/register")
    public String doRegister(User user, Model model) {
        User result = userService.register(user);
        if (result == null) {
            model.addAttribute("error", "用户名已存在");
            return "register";
        }
        model.addAttribute("success", "注册成功，请登录");
        return "login";
    }

    /**
     * 处理登录
     */
    @PostMapping("/login")
    public String doLogin(String username, String password, HttpSession session, Model model) {
        User user = userService.login(username, password);
        if (user == null) {
            model.addAttribute("error", "用户名或密码错误");
            return "login";
        }
        // 清除密码字段后再存入Session，避免密码哈希泄露
        user.setPassword(null);
        session.setAttribute("user", user);
        return "redirect:/";
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}
