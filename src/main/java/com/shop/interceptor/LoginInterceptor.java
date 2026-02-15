package com.shop.interceptor;

import com.shop.domain.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 * 登录拦截器
 */
public class LoginInterceptor implements HandlerInterceptor {
    
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        
        // 调试日志
        System.out.println("=== LoginInterceptor ===");
        System.out.println("URI: " + uri);
        System.out.println("ContextPath: " + contextPath);
        
        // 首页直接放行
        if (uri.equals(contextPath + "/") || uri.equals(contextPath) || 
            uri.equals(contextPath + "/index") || uri.equals(contextPath + "/index.jsp")) {
            System.out.println("✅ 首页，放行");
            System.out.println("========================");
            return true;
        }
        
        // 用户相关路径放行（登录、注册）
        if (uri.startsWith(contextPath + "/user/toLogin") ||
            uri.startsWith(contextPath + "/user/login") ||
            uri.startsWith(contextPath + "/user/toRegister") ||
            uri.startsWith(contextPath + "/user/register") ||
            uri.startsWith(contextPath + "/user/verifyCode")) {
            System.out.println("✅ 用户路径，放行");
            System.out.println("========================");
            return true;
        }
        
        // 商品浏览路径放行
        if (uri.startsWith(contextPath + "/product/list") ||
            uri.startsWith(contextPath + "/product/detail")) {
            System.out.println("✅ 商品路径，放行");
            System.out.println("========================");
            return true;
        }
        
        // 检查是否是静态资源
        if (uri.endsWith(".css") || uri.endsWith(".js") || 
            uri.endsWith(".png") || uri.endsWith(".jpg") || 
            uri.endsWith(".gif") || uri.endsWith(".ico") ||
            uri.endsWith(".svg") || uri.endsWith(".woff") || 
            uri.endsWith(".woff2") || uri.endsWith(".ttf")) {
            System.out.println("✅ 静态资源，放行");
            System.out.println("========================");
            return true;
        }
        
        System.out.println("========================");
        
        // 检查登录状态
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            // 未登录，跳转到登录页面
            System.out.println("❌ 未登录，重定向到登录页");
            response.sendRedirect(contextPath + "/user/toLogin");
            return false;
        }
        
        System.out.println("✅ 已登录，放行");
        return true;
    }
}
