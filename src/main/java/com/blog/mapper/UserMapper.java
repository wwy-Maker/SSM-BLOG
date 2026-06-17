package com.blog.mapper;

import com.blog.entity.User;
import org.apache.ibatis.annotations.Param;

/**
 * 用户 Mapper
 */
public interface UserMapper {

    /**
     * 根据用户名和密码查询用户（登录用）
     */
    User findByUsernameAndPassword(@Param("username") String username, @Param("password") String password);

    /**
     * 根据用户名查询（检查重复）
     */
    User findByUsername(String username);

    /**
     * 注册新用户
     */
    int insert(User user);

    /**
     * 根据ID查询
     */
    User findById(Integer id);
}
