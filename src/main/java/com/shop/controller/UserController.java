package com.shop.controller;

import com.shop.domain.User;
import com.shop.service.UserService;
import com.shop.utils.MD5Utils;
import com.shop.utils.VerifyCodeUtils;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * 用户Controller
 */
@Controller
@RequestMapping("/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    /**
     * 跳转到登录页面
     */
    @GetMapping("/toLogin")
    public String toLogin() {
        return "login";
    }
    
    /**
     * 用户登录
     */
    @PostMapping("/login")
    @ResponseBody
    public Map<String, Object> login(@RequestParam String username,
                                    @RequestParam String password,
                                    @RequestParam String verifyCode,
                                    HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        // 验证验证码
        String sessionCode = (String) session.getAttribute("verifyCode");
        session.removeAttribute("verifyCode");
        
        if (sessionCode == null || !sessionCode.equalsIgnoreCase(verifyCode)) {
            result.put("success", false);
            result.put("message", "验证码错误！");
            return result;
        }
        
        // 验证用户名密码
        User user = userService.login(username, MD5Utils.md5(password));
        if (user != null && user.getStatus() == 1) {
            session.setAttribute("user", user);
            
            result.put("success", true);
            result.put("role", user.getRole());
        } else if (user != null && user.getStatus() == 0) {
            result.put("success", false);
            result.put("message", "账号已被禁用！");
        } else {
            result.put("success", false);
            result.put("message", "用户名或密码错误！");
        }
        
        return result;
    }
    
    /**
     * 跳转到注册页面
     */
    @GetMapping("/toRegister")
    public String toRegister() {
        return "register";
    }
    
    /**
     * 用户注册
     */
    @PostMapping("/register")
    @ResponseBody
    public Map<String, Object> register(@RequestBody User user) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = userService.register(user);
        if (success) {
            result.put("success", true);
            result.put("message", "注册成功！");
        } else {
            result.put("success", false);
            result.put("message", "用户名已存在！");
        }
        
        return result;
    }
    
    /**
     * 生成验证码
     */
    @GetMapping("/verifyCode")
    public void verifyCode(HttpServletResponse response, HttpSession session) throws IOException {
        // 生成验证码
        String code = VerifyCodeUtils.generateVerifyCode(4);
        session.setAttribute("verifyCode", code);
        
        // 生成图片
        BufferedImage image = VerifyCodeUtils.createImage(code);
        
        // 输出图片
        response.setContentType("image/png");
        ImageIO.write(image, "png", response.getOutputStream());
    }
    
    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // 清除Session
        session.invalidate();
        return "redirect:/user/toLogin";
    }
    
    /**
     * 查看个人信息
     */
    @GetMapping("/info")
    public String info(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        User userInfo = userService.findById(user.getId());
        model.addAttribute("user", userInfo);
        return "userInfo";
    }
    
    /**
     * 跳转到编辑个人信息页面
     */
    @GetMapping("/toEdit")
    public String toEdit(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        User userInfo = userService.findById(user.getId());
        model.addAttribute("user", userInfo);
        return "userEdit";
    }
    
    /**
     * 更新个人信息
     */
    @PostMapping("/update")
    @ResponseBody
    public Map<String, Object> update(@RequestBody User user, HttpSession session) {
        System.out.println("========== UserController.update() 被调用 ==========");
        System.out.println("接收到的用户数据: " + user);
        System.out.println("avatar字段: " + user.getAvatar());
        
        Map<String, Object> result = new HashMap<>();
        
        User sessionUser = (User) session.getAttribute("user");
        user.setId(sessionUser.getId());
        
        boolean success = userService.updateUser(user);
        if (success) {
            // 更新session中的用户信息
            User updatedUser = userService.findById(user.getId());
            System.out.println("更新后的用户信息: " + updatedUser);
            System.out.println("更新后的avatar: " + updatedUser.getAvatar());
            session.setAttribute("user", updatedUser);
            
            result.put("success", true);
            result.put("message", "更新成功！");
        } else {
            result.put("success", false);
            result.put("message", "更新失败！");
        }
        
        return result;
    }
    
    /**
     * 修改密码
     */
    @PostMapping("/changePassword")
    @ResponseBody
    public Map<String, Object> changePassword(@RequestParam String oldPassword,
                                              @RequestParam String newPassword,
                                              HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        User user = (User) session.getAttribute("user");
        boolean success = userService.updatePassword(user.getId(), oldPassword, newPassword);
        
        if (success) {
            result.put("success", true);
            result.put("message", "密码修改成功，请重新登录！");
            session.invalidate();
        } else {
            result.put("success", false);
            result.put("message", "原密码错误！");
        }
        
        return result;
    }
    
    /**
     * 上传用户头像
     */
    @PostMapping("/uploadAvatar")
    @ResponseBody
    public Map<String, Object> uploadAvatar(@RequestParam("file") MultipartFile file, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            System.out.println("========== 开始上传头像 ==========");
            System.out.println("文件名: " + file.getOriginalFilename());
            System.out.println("文件大小: " + file.getSize() + " bytes");
            System.out.println("文件类型: " + file.getContentType());
            
            // 1. 验证文件是否为空
            if (file.isEmpty()) {
                result.put("success", false);
                result.put("message", "请选择文件");
                return result;
            }
            
            // 2. 验证文件类型
            String contentType = file.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                result.put("success", false);
                result.put("message", "只能上传图片文件");
                return result;
            }
            
            // 3. 验证文件大小（2MB）
            if (file.getSize() > 2 * 1024 * 1024) {
                result.put("success", false);
                result.put("message", "文件大小不能超过2MB");
                return result;
            }
            
            // 4. 获取文件扩展名
            String originalFilename = file.getOriginalFilename();
            String extension = "";
            if (originalFilename != null && originalFilename.contains(".")) {
                extension = originalFilename.substring(originalFilename.lastIndexOf("."));
            }
            
            // 5. 生成唯一文件名
            String newFilename = UUID.randomUUID().toString() + extension;
            System.out.println("生成的新文件名: " + newFilename);
            
            // 6. 获取运行时目录的真实路径
            String runtimeAvatarPath = session.getServletContext().getRealPath("/avatar");
            System.out.println("运行时头像目录: " + runtimeAvatarPath);
            
            if (runtimeAvatarPath == null) {
                result.put("success", false);
                result.put("message", "无法获取上传目录");
                return result;
            }
            
            // 7. 保存到运行时目录（target/shop-ssm/avatar）
            File runtimeAvatarDir = new File(runtimeAvatarPath);
            if (!runtimeAvatarDir.exists()) {
                boolean created = runtimeAvatarDir.mkdirs();
                System.out.println("创建运行时目录结果: " + created);
            }
            
            File runtimeFile = new File(runtimeAvatarDir, newFilename);
            System.out.println("准备保存到运行时目录: " + runtimeFile.getAbsolutePath());
            
            try {
                file.transferTo(runtimeFile);
                System.out.println("✓ 文件已保存到运行时目录");
                System.out.println("✓ 文件路径: " + runtimeFile.getAbsolutePath());
                System.out.println("✓ 文件是否存在: " + runtimeFile.exists());
                System.out.println("✓ 文件大小: " + runtimeFile.length() + " bytes");
            } catch (Exception e) {
                System.err.println("✗ 保存到运行时目录失败:");
                e.printStackTrace();
                throw e;
            }
            
            // 8. 同时保存到源代码目录（src/main/webapp/avatar）
            // 通过运行时路径推算源代码路径
            String srcAvatarPath = null;
            if (runtimeAvatarPath.contains("target")) {
                // 从 target 路径推算源代码路径
                // 例如: D:\0-SSM\shop-ssm\target\shop-ssm\avatar
                // 转换为: D:\0-SSM\shop-ssm\src\main\webapp\avatar
                String projectRoot = runtimeAvatarPath.substring(0, runtimeAvatarPath.indexOf("target"));
                srcAvatarPath = projectRoot + "src" + File.separator + "main" + 
                               File.separator + "webapp" + File.separator + "avatar";
                
                System.out.println("源代码头像目录: " + srcAvatarPath);
                
                File srcAvatarDir = new File(srcAvatarPath);
                if (!srcAvatarDir.exists()) {
                    boolean created = srcAvatarDir.mkdirs();
                    System.out.println("创建源代码目录结果: " + created);
                }
                
                File srcFile = new File(srcAvatarDir, newFilename);
                try {
                    java.nio.file.Files.copy(runtimeFile.toPath(), srcFile.toPath(), 
                        java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                    System.out.println("✓ 文件已同步到源代码目录");
                    System.out.println("✓ 文件路径: " + srcFile.getAbsolutePath());
                    System.out.println("✓ 文件是否存在: " + srcFile.exists());
                } catch (Exception e) {
                    System.err.println("⚠ 同步到源代码目录失败（不影响使用）:");
                    e.printStackTrace();
                    // 源代码目录同步失败不影响主流程
                }
            } else {
                System.out.println("⚠ 无法推算源代码目录路径，跳过同步");
            }
            
            // 9. 返回相对路径
            String avatarPath = "/avatar/" + newFilename;
            
            result.put("success", true);
            result.put("path", avatarPath);
            result.put("message", "上传成功");
            
            System.out.println("✓ 头像上传成功，访问路径: " + avatarPath);
            System.out.println("========== 上传完成 ==========");
            
        } catch (Exception e) {
            System.err.println("========== 上传失败 ==========");
            System.err.println("✗ 头像上传失败:");
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "上传失败：" + e.getMessage());
        }
        
        return result;
    }
}
