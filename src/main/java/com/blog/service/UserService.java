package com.blog.service;

import com.blog.entity.User;

/**
 * 用户服务接口
 */
public interface UserService {

    /**
     * 用户登录，成功返回用户对象，失败返回 null
     */
    User login(String username, String password);

    /**
     * 用户注册，成功返回用户对象，失败返回 null
     */
    User register(User user);
}
