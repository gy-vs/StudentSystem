package com.student.controller;

import com.student.entity.User;
import com.student.service.UserService;
import com.student.util.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

/**
 * 登录控制器
 */
@Controller
public class LoginController {

    private static final Logger logger = LoggerFactory.getLogger(LoginController.class);

    public static final String SESSION_USER = "loginUser";

    @Autowired
    private UserService userService;

    /**
     * 登录页面
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    /**
     * 执行登录
     */
    @PostMapping("/doLogin")
    @ResponseBody
    public Result<User> doLogin(String username, String password, HttpSession session) {
        try {
            User user = userService.login(username, password);
            if (user != null) {
                user.setPassword(null);
                session.setAttribute(SESSION_USER, user);
                logger.info("用户登录成功: {}", username);
                return Result.success("登录成功", user);
            } else {
                return Result.error("用户名或密码错误");
            }
        } catch (Exception e) {
            logger.error("登录异常", e);
            return Result.error("登录失败，请稍后重试");
        }
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        User user = (User) session.getAttribute(SESSION_USER);
        if (user != null) {
            logger.info("用户退出登录: {}", user.getUsername());
        }
        session.invalidate();
        return "redirect:/login";
    }

    /**
     * 主页
     */
    @GetMapping({"/", "/index"})
    public String index() {
        return "index";
    }
}
