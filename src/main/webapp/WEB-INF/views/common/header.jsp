<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : '小兔鲜儿商城'}</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "PingFang SC", "Hiragino Sans GB", "Microsoft YaHei", sans-serif;
            background: #f5f5f5;
            color: #333;
            line-height: 1.6;
        }
        
        a {
            text-decoration: none;
            color: inherit;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        /* 主导航 */
        .header {
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .header .container {
            display: flex;
            align-items: center;
            height: 64px;
        }
        
        .logo {
            display: flex;
            align-items: center;
            font-size: 20px;
            font-weight: 600;
            color: #27ba9b;
            margin-right: 50px;
        }
        
        .logo svg {
            width: 28px;
            height: 28px;
            margin-right: 6px;
        }
        
        .nav {
            display: flex;
            flex: 1;
            gap: 32px;
        }
        
        .nav a {
            color: #333;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.2s;
            position: relative;
            padding: 20px 0;
        }
        
        .nav a:hover,
        .nav a.active {
            color: #27ba9b;
        }
        
        .nav a.active::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: #27ba9b;
        }
        
        .header-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .search-box {
            position: relative;
        }
        
        .search-box input {
            width: 240px;
            height: 36px;
            padding: 0 40px 0 15px;
            border: 1px solid #e5e5e5;
            border-radius: 18px;
            font-size: 13px;
            background: #f7f7f7;
            transition: all 0.2s;
        }
        
        .search-box input:focus {
            outline: none;
            border-color: #27ba9b;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(39, 186, 155, 0.1);
        }
        
        .search-box input::placeholder {
            color: #999;
        }
        
        .search-box button {
            position: absolute;
            right: 5px;
            top: 50%;
            transform: translateY(-50%);
            width: 28px;
            height: 28px;
            border: none;
            background: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            transition: color 0.2s;
        }
        
        .search-box button:hover {
            color: #27ba9b;
        }
        
        .cart-btn {
            position: relative;
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 8px 16px;
            background: #fff;
            border: 1px solid #e5e5e5;
            border-radius: 18px;
            cursor: pointer;
            transition: all 0.2s;
            color: #666;
            font-size: 13px;
        }
        
        .cart-btn:hover {
            border-color: #27ba9b;
            color: #27ba9b;
        }
        
        .cart-count {
            position: absolute;
            top: -5px;
            right: -5px;
            min-width: 18px;
            height: 18px;
            padding: 0 5px;
            background: #ff4d4f;
            color: #fff;
            border-radius: 9px;
            font-size: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
        }
        
        .user-menu {
            position: relative;
        }
        
        .user-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 4px 12px 4px 4px;
            background: #fff;
            border: 2px solid #e5e5e5;
            border-radius: 24px;
            cursor: pointer;
            transition: all 0.2s;
            min-width: 48px;
            min-height: 48px;
        }
        
        .user-btn:hover {
            border-color: #27ba9b;
            transform: scale(1.05);
        }
        
        .user-name {
            font-size: 14px;
            font-weight: 500;
            color: #333;
            max-width: 100px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
        }
        
        .user-avatar-text {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #27ba9b 0%, #1ea886 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 16px;
            font-weight: 600;
        }
        
        .user-dropdown {
            position: absolute;
            top: calc(100% + 8px);
            right: 0;
            min-width: 180px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.12);
            opacity: 0;
            visibility: hidden;
            transform: translateY(-10px);
            transition: all 0.3s;
            z-index: 1000;
        }
        
        .user-menu:hover .user-dropdown {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }
        
        .user-dropdown::before {
            content: '';
            position: absolute;
            top: -6px;
            right: 20px;
            width: 12px;
            height: 12px;
            background: #fff;
            transform: rotate(45deg);
            box-shadow: -2px -2px 4px rgba(0,0,0,0.05);
        }
        
        .dropdown-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 20px;
            color: #666;
            font-size: 14px;
            transition: all 0.2s;
            position: relative;
            z-index: 1;
        }
        
        .dropdown-item:first-child {
            border-radius: 12px 12px 0 0;
        }
        
        .dropdown-item:last-child {
            border-radius: 0 0 12px 12px;
            border-top: 1px solid #f0f0f0;
        }
        
        .dropdown-item:hover {
            background: #f7f7f7;
            color: #27ba9b;
        }
        
        .dropdown-item svg {
            width: 18px;
            height: 18px;
            fill: currentColor;
        }
        
        .dropdown-item.logout:hover {
            color: #ff4d4f;
            background: #fff1f0;
        }
        
        /* 页面主体 */
        .main-content {
            min-height: calc(100vh - 250px);
            padding: 0;
        }
        
        /* 按钮样式 */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 24px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            gap: 6px;
        }
        
        .btn-primary {
            background: #27ba9b;
            color: #fff;
        }
        
        .btn-primary:hover {
            background: #1fa883;
        }
        
        .btn-secondary {
            background: #fff;
            color: #666;
            border: 1px solid #e5e5e5;
        }
        
        .btn-secondary:hover {
            border-color: #27ba9b;
            color: #27ba9b;
        }
        
        /* SVG图标 */
        .icon {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        .icon-sm {
            width: 16px;
            height: 16px;
        }
        
        .icon-lg {
            width: 24px;
            height: 24px;
        }
    </style>
</head>
<body>
    <!-- 主导航 -->
    <header class="header">
        <div class="container">
            <a href="${pageContext.request.contextPath}/" class="logo">
                <img src="${pageContext.request.contextPath}/logo/Rabbit.svg" alt="小兔鲜儿" style="width: 28px; height: 28px; margin-right: 6px; filter: invert(58%) sepia(73%) saturate(446%) hue-rotate(115deg) brightness(95%) contrast(89%);">
                小兔鲜儿
            </a>
            
            <nav class="nav">
                <a href="${pageContext.request.contextPath}/" class="${pageTitle == '首页' ? 'active' : ''}">首页</a>
                <a href="${pageContext.request.contextPath}/product/list" class="${pageTitle == '商品列表' ? 'active' : ''}">全部商品</a>
                <a href="${pageContext.request.contextPath}/cart/list" class="${pageTitle == '购物车' ? 'active' : ''}">购物车</a>
                <a href="${pageContext.request.contextPath}/order/list" class="${pageTitle == '我的订单' || pageTitle == '订单列表' ? 'active' : ''}">我的订单</a>
            </nav>
            
            <div class="header-actions">
                <div class="search-box">
                    <form action="${pageContext.request.contextPath}/product/list" method="get">
                        <input type="text" name="name" placeholder="搜索商品名称" value="${param.name}">
                        <button type="submit">
                            <img src="${pageContext.request.contextPath}/img/search.svg" class="icon" alt="搜索">
                        </button>
                    </form>
                </div>
                
                <a href="${pageContext.request.contextPath}/cart/list" class="cart-btn">
                    <img src="${pageContext.request.contextPath}/img/cat.svg" class="icon" alt="购物车">
                    <span class="cart-count" id="cartCount" style="display: none;">0</span>
                </a>
                
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="user-menu">
                            <div class="user-btn">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.avatar}">
                                        <img src="${pageContext.request.contextPath}${sessionScope.user.avatar}" 
                                             alt="用户头像" 
                                             class="user-avatar"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                        <div class="user-avatar-text" style="display: none;">${sessionScope.user.realName.substring(0, 1)}</div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="user-avatar-text">${sessionScope.user.realName.substring(0, 1)}</div>
                                    </c:otherwise>
                                </c:choose>
                                <span class="user-name">${sessionScope.user.realName != null ? sessionScope.user.realName : sessionScope.user.username}</span>
                            </div>
                            <div class="user-dropdown">
                                <a href="${pageContext.request.contextPath}/user/info" class="dropdown-item">
                                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                                    </svg>
                                    个人信息
                                </a>
                                <a href="${pageContext.request.contextPath}/order/list" class="dropdown-item">
                                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                                    </svg>
                                    我的订单
                                </a>
                                <c:if test="${sessionScope.user.role == 1}">
                                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="dropdown-item">
                                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z"/>
                                        </svg>
                                        管理后台
                                    </a>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/user/logout" class="dropdown-item logout" onclick="return confirm('确定要退出登录吗？')">
                                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M17 7l-1.41 1.41L18.17 11H8v2h10.17l-2.58 2.58L17 17l5-5zM4 5h8V3H4c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h8v-2H4V5z"/>
                                    </svg>
                                    退出登录
                                </a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/user/toLogin" class="user-btn" style="padding: 8px;">
                            <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" style="width: 28px; height: 28px;">
                                <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                            </svg>
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>
