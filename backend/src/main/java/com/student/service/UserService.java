package com.student.service;

import com.student.entity.User;

/**
 * 用户服务接口
 */
public interface UserService {

    /**
     * 用户登录
     * @param username 用户名
     * @param password 密码(明文)
     * @return 用户信息，登录失败返回null
     */
    User login(String username, String password);

    /**
     * 根据ID查询用户
     */
    User findById(Long id);
}
