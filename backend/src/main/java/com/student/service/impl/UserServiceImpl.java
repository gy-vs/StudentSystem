package com.student.service.impl;

import com.student.entity.User;
import com.student.mapper.UserMapper;
import com.student.service.UserService;
import com.student.util.MD5Util;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * 用户服务实现类
 */
@Service
public class UserServiceImpl implements UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserServiceImpl.class);

    @Autowired
    private UserMapper userMapper;

    @Override
    public User login(String username, String password) {
        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            return null;
        }

        User user = userMapper.findByUsername(username);
        if (user == null) {
            logger.warn("登录失败: 用户不存在 - {}", username);
            return null;
        }

        String encryptedPassword = MD5Util.encrypt(password);
        if (!user.getPassword().equalsIgnoreCase(encryptedPassword)) {
            logger.warn("登录失败: 密码错误 - {}", username);
            return null;
        }

        logger.info("登录成功: {}", username);
        return user;
    }

    @Override
    public User findById(Long id) {
        return userMapper.findById(id);
    }
}
