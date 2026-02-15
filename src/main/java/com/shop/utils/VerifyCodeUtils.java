package com.shop.utils;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.util.Random;

/**
 * 验证码工具类
 */
public class VerifyCodeUtils {
    
    private static final String CODES = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    private static final Random RANDOM = new Random();
    
    /**
     * 生成验证码字符串
     */
    public static String generateVerifyCode(int length) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < length; i++) {
            int index = RANDOM.nextInt(CODES.length());
            sb.append(CODES.charAt(index));
        }
        return sb.toString();
    }
    
    /**
     * 生成验证码图片
     */
    public static BufferedImage createImage(String code) {
        int width = 120;
        int height = 40;
        
        BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = image.createGraphics();
        
        // 设置背景色
        g.setColor(new Color(240, 240, 240));
        g.fillRect(0, 0, width, height);
        
        // 绘制边框
        g.setColor(Color.GRAY);
        g.drawRect(0, 0, width - 1, height - 1);
        
        // 绘制干扰线
        for (int i = 0; i < 5; i++) {
            g.setColor(getRandomColor());
            g.drawLine(RANDOM.nextInt(width), RANDOM.nextInt(height),
                      RANDOM.nextInt(width), RANDOM.nextInt(height));
        }
        
        // 绘制验证码
        g.setFont(new Font("Arial", Font.BOLD, 28));
        int x = 15;
        for (int i = 0; i < code.length(); i++) {
            g.setColor(getRandomColor());
            g.drawString(String.valueOf(code.charAt(i)), x, 28);
            x += 25;
        }
        
        // 绘制干扰点
        for (int i = 0; i < 50; i++) {
            g.setColor(getRandomColor());
            g.fillOval(RANDOM.nextInt(width), RANDOM.nextInt(height), 2, 2);
        }
        
        g.dispose();
        return image;
    }
    
    /**
     * 获取随机颜色
     */
    private static Color getRandomColor() {
        int r = RANDOM.nextInt(256);
        int g = RANDOM.nextInt(256);
        int b = RANDOM.nextInt(256);
        return new Color(r, g, b);
    }
}
