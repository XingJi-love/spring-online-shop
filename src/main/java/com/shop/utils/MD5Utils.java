package com.shop.utils;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * MD5加密工具类
 * 用于密码等敏感信息的加密处理
 */
public final class MD5Utils {
    
    // 十六进制字符数组
    private static final char[] HEX_CHARS = {
        '0', '1', '2', '3', '4', '5', '6', '7', 
        '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'
    };
    
    // 私有构造函数，防止实例化
    private MD5Utils() {
        throw new AssertionError("工具类不允许实例化");
    }
    
    /**
     * MD5加密
     * @param strSrc 待加密的字符串
     * @return 加密后的32位小写十六进制字符串
     */
    public static String md5(String strSrc) {
        return encrypt(strSrc);
    }
    
    /**
     * MD5加密（内部方法）
     * @param strSrc 待加密的字符串
     * @return 加密后的32位小写十六进制字符串
     */
    public static String encrypt(String strSrc) {
        if (strSrc == null || strSrc.isEmpty()) {
            throw new IllegalArgumentException("待加密字符串不能为空");
        }
        
        try {
            // 使用UTF-8编码获取字节数组
            byte[] bytes = strSrc.getBytes(StandardCharsets.UTF_8);
            
            // 获取MD5摘要算法实例
            MessageDigest md = MessageDigest.getInstance("MD5");
            
            // 执行加密
            byte[] digest = md.digest(bytes);
            
            // 将字节数组转换为十六进制字符串
            return bytesToHex(digest);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("MD5加密算法不可用", e);
        }
    }
    
    /**
     * 将字节数组转换为十六进制字符串
     * @param bytes 字节数组
     * @return 十六进制字符串
     */
    private static String bytesToHex(byte[] bytes) {
        char[] chars = new char[bytes.length * 2];
        int index = 0;
        
        for (byte b : bytes) {
            chars[index++] = HEX_CHARS[(b >>> 4) & 0x0F];
            chars[index++] = HEX_CHARS[b & 0x0F];
        }
        
        return new String(chars);
    }
    
    /**
     * 验证明文与密文是否匹配
     * @param plainText 明文
     * @param encryptedText 密文
     * @return 是否匹配
     */
    public static boolean verify(String plainText, String encryptedText) {
        if (plainText == null || encryptedText == null) {
            return false;
        }
        
        String encrypted = encrypt(plainText);
        return encrypted.equals(encryptedText);
    }
}
