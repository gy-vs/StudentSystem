package com.student.util;

import org.apache.commons.codec.digest.DigestUtils;

/**
 * MD5加密工具类
 */
public class MD5Util {

    private MD5Util() {}

    /**
     * MD5加密
     */
    public static String encrypt(String text) {
        if (text == null || text.isEmpty()) {
            return null;
        }
        return DigestUtils.md5Hex(text);
    }

    /**
     * 验证密码
     */
    public static boolean verify(String text, String md5) {
        if (text == null || md5 == null) {
            return false;
        }
        return md5.equalsIgnoreCase(encrypt(text));
    }
}
