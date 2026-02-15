<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="个人中心" scope="request"/>
<jsp:include page="common/header.jsp"/>

<div class="main-content">
    <style>
        .user-center-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 24px;
            display: flex;
            gap: 24px;
        }
        
        /* 侧边栏 */
        .sidebar {
            width: 240px;
            flex-shrink: 0;
        }
        
        .sidebar-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #f0f4f3;
        }
        
        .sidebar-header {
            margin-bottom: 24px;
            padding: 0 8px;
        }
        
        .sidebar-title {
            font-size: 16px;
            font-weight: 700;
            color: #333;
            margin-bottom: 4px;
        }
        
        .sidebar-subtitle {
            font-size: 12px;
            color: #999;
        }
        
        .sidebar-nav {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        
        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 10px;
            color: #666;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.2s;
        }
        
        .sidebar-nav a:hover {
            background: #f7f7f7;
        }
        
        .sidebar-nav a.active {
            background: rgba(39, 186, 155, 0.1);
            color: #27ba9b;
            font-weight: 600;
        }
        
        .nav-icon {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        /* 主内容区 */
        .main-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 24px;
        }
        
        /* 用户资料卡片 */
        .profile-card {
            background: #fff;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #f0f4f3;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
        }
        
        .profile-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .profile-avatar {
            width: 96px;
            height: 96px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid rgba(39, 186, 155, 0.1);
        }
        
        .profile-details h2 {
            font-size: 24px;
            font-weight: 700;
            color: #333;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .profile-badges {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        
        .badge {
            padding: 4px 12px;
            font-size: 11px;
            font-weight: 600;
            border-radius: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .badge-admin {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
        }
        
        .badge-member {
            background: linear-gradient(135deg, #ffd89b 0%, #19547b 100%);
            color: #fff;
        }
        
        .member-type {
            font-size: 13px;
            color: #999;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .member-type::before {
            content: '•';
            color: #27ba9b;
            font-size: 16px;
        }
        
        .profile-actions {
            display: flex;
            gap: 12px;
        }
        
        .btn {
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            border: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        
        .btn-primary {
            background: #27ba9b;
            color: #fff;
        }
        
        .btn-primary:hover {
            background: #1fa883;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
        }
        
        .btn-secondary {
            background: #fff;
            color: #27ba9b;
            border: 1px solid #27ba9b;
        }
        
        .btn-secondary:hover {
            background: rgba(39, 186, 155, 0.1);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(39, 186, 155, 0.2);
        }
        
        /* 统计卡片 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }
        
        .stat-card {
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #f0f4f3;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .stat-card:hover {
            border-color: rgba(39, 186, 155, 0.3);
            transform: translateY(-2px);
        }
        
        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: rgba(39, 186, 155, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #27ba9b;
            margin-bottom: 12px;
            transition: all 0.2s;
        }
        
        .stat-card:hover .stat-icon {
            transform: scale(1.1);
        }
        
        .stat-icon svg {
            width: 24px;
            height: 24px;
            fill: currentColor;
        }
        
        .stat-label {
            font-size: 13px;
            font-weight: 600;
            color: #666;
            margin-bottom: 4px;
        }
        
        .stat-value {
            font-size: 20px;
            font-weight: 700;
            color: #333;
        }
        
        /* 近期订单 */
        .orders-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #f0f4f3;
            overflow: hidden;
        }
        
        .orders-header {
            padding: 20px 24px;
            border-bottom: 1px solid #f0f4f3;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .orders-title {
            font-size: 16px;
            font-weight: 700;
            color: #333;
        }
        
        .view-all-link {
            font-size: 13px;
            color: #27ba9b;
            text-decoration: none;
            font-weight: 600;
        }
        
        .view-all-link:hover {
            text-decoration: underline;
        }
        
        .orders-list {
            display: flex;
            flex-direction: column;
        }
        
        .order-item {
            padding: 20px 24px;
            border-bottom: 1px solid #f0f4f3;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: all 0.2s;
        }
        
        .order-item:last-child {
            border-bottom: none;
        }
        
        .order-item:hover {
            background: #fafafa;
        }
        
        .order-content {
            display: flex;
            align-items: center;
            gap: 16px;
            flex: 1;
        }
        
        .order-image {
            width: 64px;
            height: 64px;
            border-radius: 8px;
            object-fit: cover;
            background: #f5f5f5;
        }
        
        .order-details {
            flex: 1;
        }
        
        .order-name {
            font-size: 14px;
            font-weight: 600;
            color: #333;
            margin-bottom: 6px;
        }
        
        .order-time {
            font-size: 12px;
            color: #999;
        }
        
        .order-status-info {
            text-align: right;
        }
        
        .order-status {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 4px;
        }
        
        .order-status.pending { color: #ff4d4f; }
        .order-status.shipping { color: #27ba9b; }
        .order-status.completed { color: #999; }
        
        .order-price {
            font-size: 12px;
            color: #999;
        }
        
        /* 推荐商品 */
        .recommend-section {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        
        .section-title {
            font-size: 16px;
            font-weight: 700;
            color: #333;
            padding: 0 4px;
        }
        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }
        
        .product-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #f0f4f3;
            transition: all 0.2s;
            cursor: pointer;
        }
        
        .product-card:hover {
            box-shadow: 0 4px 16px rgba(0,0,0,0.08);
            transform: translateY(-2px);
        }
        
        .product-image-wrapper {
            position: relative;
            padding-top: 100%;
            overflow: hidden;
            background: #f5f5f5;
        }
        
        .product-image {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s;
        }
        
        .product-card:hover .product-image {
            transform: scale(1.05);
        }
        
        .product-info {
            padding: 12px;
        }
        
        .product-name {
            font-size: 13px;
            font-weight: 500;
            color: #333;
            margin-bottom: 8px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            line-height: 1.4;
            min-height: 36px;
        }
        
        .product-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        
        .product-price {
            font-size: 16px;
            font-weight: 700;
            color: #ff4d4f;
        }
        
        .add-cart-btn {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: rgba(39, 186, 155, 0.1);
            border: none;
            color: #27ba9b;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .add-cart-btn:hover {
            background: #27ba9b;
            color: #fff;
            transform: scale(1.1);
        }
        
        .add-cart-btn svg {
            width: 18px;
            height: 18px;
            fill: currentColor;
        }
        
        /* 响应式 */
        @media (max-width: 1024px) {
            .user-center-container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
            }
            
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .products-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 640px) {
            .profile-card {
                flex-direction: column;
                text-align: center;
            }
            
            .profile-info {
                flex-direction: column;
            }
            
            .profile-actions {
                width: 100%;
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
        }
    </style>

    
    <div class="user-center-container">
        <!-- 侧边栏导航 -->
        <aside class="sidebar">
            <div class="sidebar-card">
                <div class="sidebar-header">
                    <h1 class="sidebar-title">个人中心</h1>
                    <p class="sidebar-subtitle">管理您的账号与订单</p>
                </div>
                <nav class="sidebar-nav">
                    <a href="${pageContext.request.contextPath}/user/info" class="active">
                        <svg class="nav-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                        </svg>
                        <span>个人中心</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/order/list">
                        <svg class="nav-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                        </svg>
                        <span>我的订单</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/cart/list">
                        <img src="${pageContext.request.contextPath}/img/cat.svg" class="nav-icon" alt="购物车">
                        <span>我的购物车</span>
                    </a>
                </nav>
            </div>
        </aside>

        <!-- 主内容区 -->
        <section class="main-section">
            <!-- 用户资料卡片 -->
            <div class="profile-card">
                <div class="profile-info">
                    <img src="${user.avatar != null ? pageContext.request.contextPath.concat(user.avatar) : pageContext.request.contextPath.concat('/logo/Rabbit.svg')}" 
                         alt="用户头像" 
                         class="profile-avatar"
                         onerror="this.src='${pageContext.request.contextPath}/logo/Rabbit.svg'">
                    <div class="profile-details">
                        <h2>${sessionScope.user.realName != null ? sessionScope.user.realName : sessionScope.user.username}</h2>
                        <div class="profile-badges">
                            <c:choose>
                                <c:when test="${sessionScope.user.role == 1}">
                                    <span class="badge badge-admin">管理员</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-member">普通会员</span>
                                </c:otherwise>
                            </c:choose>
                            <span class="member-type">欢迎来到小兔鲜儿</span>
                        </div>
                    </div>
                </div>
                <div class="profile-actions">
                    <button class="btn btn-secondary" onclick="location.href='${pageContext.request.contextPath}/user/toEdit'">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" style="margin-right: 6px;">
                            <path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z" fill="currentColor"/>
                        </svg>
                        修改资料
                    </button>
                </div>
            </div>
            
            <!-- 统计卡片 -->
            <div class="stats-grid">
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/order/list?status=0'">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M21 18v1c0 1.1-.9 2-2 2H5c-1.11 0-2-.9-2-2V5c0-1.1.89-2 2-2h14c1.1 0 2 .9 2 2v1h-9c-1.11 0-2 .9-2 2v8c0 1.1.89 2 2 2h9zm-9-2h10V8H12v8zm4-2.5c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5z"/>
                        </svg>
                    </div>
                    <h3 class="stat-label">待付款</h3>
                    <p class="stat-value" id="pendingPayment">0</p>
                </div>
                
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/order/list?status=1'">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M18 18.5c.83 0 1.5-.67 1.5-1.5s-.67-1.5-1.5-1.5-1.5.67-1.5 1.5.67 1.5 1.5 1.5zm1.5-9H17V12h4.46L19.5 9.5zM6 18.5c.83 0 1.5-.67 1.5-1.5s-.67-1.5-1.5-1.5-1.5.67-1.5 1.5.67 1.5 1.5 1.5zM20 8l3 4v5h-2c0 1.66-1.34 3-3 3s-3-1.34-3-3H9c0 1.66-1.34 3-3 3s-3-1.34-3-3H1V6c0-1.11.89-2 2-2h14v4h3zM3 6v9h.76c.55-.61 1.35-1 2.24-1 .89 0 1.69.39 2.24 1H15V6H3z"/>
                        </svg>
                    </div>
                    <h3 class="stat-label">待发货</h3>
                    <p class="stat-value" id="pendingShip">0</p>
                </div>
                
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/order/list?status=2'">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                        </svg>
                    </div>
                    <h3 class="stat-label">待收货</h3>
                    <p class="stat-value" id="pendingReceive">0</p>
                </div>
                
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/order/list?status=3'">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 9h12v2H6V9zm8 5H6v-2h8v2zm4-6H6V6h12v2z"/>
                        </svg>
                    </div>
                    <h3 class="stat-label">已完成</h3>
                    <p class="stat-value" id="completed">0</p>
                </div>
            </div>

            <!-- 近期订单 -->
            <div class="orders-card">
                <div class="orders-header">
                    <h2 class="orders-title">近期订单</h2>
                    <a href="${pageContext.request.contextPath}/order/list" class="view-all-link">查看全部订单</a>
                </div>
                <div class="orders-list" id="recentOrders">
                    <!-- 订单将通过JavaScript动态加载 -->
                    <div class="order-item">
                        <div class="order-content">
                            <img src="${pageContext.request.contextPath}/product/fresh1.png" 
                                 alt="商品图片" 
                                 class="order-image">
                            <div class="order-details">
                                <p class="order-name">暂无订单</p>
                                <p class="order-time">快去商城逛逛吧</p>
                            </div>
                        </div>
                        <div class="order-status-info">
                            <p class="order-status completed">-</p>
                            <p class="order-price">¥0.00</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- 为你推荐 -->
            <div class="recommend-section">
                <h2 class="section-title">为你推荐</h2>
                <div class="products-grid">
                    <c:forEach items="${recommendProducts}" var="product" begin="0" end="3">
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/detail?id=${product.id}'">
                            <div class="product-image-wrapper">
                                <img src="${pageContext.request.contextPath}${product.image}" 
                                     alt="${product.name}" 
                                     class="product-image"
                                     onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                            </div>
                            <div class="product-info">
                                <p class="product-name">${product.name}</p>
                                <div class="product-footer">
                                    <span class="product-price">¥<fmt:formatNumber value="${product.price}" pattern="0.00"/></span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <!-- 如果没有推荐商品，显示默认商品 -->
                    <c:if test="${empty recommendProducts}">
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/list'">
                            <div class="product-image-wrapper">
                                <img src="${pageContext.request.contextPath}/product/fresh1.png" 
                                     alt="新鲜蔬菜" 
                                     class="product-image">
                            </div>
                            <div class="product-info">
                                <p class="product-name">特级新鲜嫩绿有机生菜 250g*2</p>
                                <div class="product-footer">
                                    <span class="product-price">¥12.90</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/list'">
                            <div class="product-image-wrapper">
                                <img src="${pageContext.request.contextPath}/product/fresh2.png" 
                                     alt="新鲜水果" 
                                     class="product-image">
                            </div>
                            <div class="product-info">
                                <p class="product-name">全麦手工欧包 低脂健康早餐</p>
                                <div class="product-footer">
                                    <span class="product-price">¥19.90</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/list'">
                            <div class="product-image-wrapper">
                                <img src="${pageContext.request.contextPath}/product/fresh3.png" 
                                     alt="海鲜" 
                                     class="product-image">
                            </div>
                            <div class="product-info">
                                <p class="product-name">挪威冰鲜三文鱼中段 300g</p>
                                <div class="product-footer">
                                    <span class="product-price">¥89.00</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/list'">
                            <div class="product-image-wrapper">
                                <img src="${pageContext.request.contextPath}/product/fresh4.png" 
                                     alt="水果" 
                                     class="product-image">
                            </div>
                            <div class="product-info">
                                <p class="product-name">安岳黄柠檬 新鲜多汁 5枚装</p>
                                <div class="product-footer">
                                    <span class="product-price">¥9.90</span>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </section>
    </div>
</div>

<script>
    // 加载订单统计
    function loadOrderStats() {
        fetch('${pageContext.request.contextPath}/order/stats')
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.success) {
                    document.getElementById('pendingPayment').textContent = data.pendingPayment || 0;
                    document.getElementById('pendingShip').textContent = data.pendingShip || 0;
                    document.getElementById('pendingReceive').textContent = data.pendingReceive || 0;
                    document.getElementById('completed').textContent = data.completed || 0;
                }
            })
            .catch(function(err) {
                console.error('加载订单统计失败', err);
            });
    }
    
    // 加载近期订单
    function loadRecentOrders() {
        fetch('${pageContext.request.contextPath}/order/recent?limit=2')
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.success && data.orders && data.orders.length > 0) {
                    var html = '';
                    data.orders.forEach(function(order) {
                        var statusText = '';
                        var statusClass = '';
                        switch(order.status) {
                            case 0: statusText = '待付款'; statusClass = 'pending'; break;
                            case 1: statusText = '待发货'; statusClass = 'pending'; break;
                            case 2: statusText = '待收货'; statusClass = 'shipping'; break;
                            case 3: statusText = '已完成'; statusClass = 'completed'; break;
                            case 4: statusText = '已取消'; statusClass = 'completed'; break;
                        }
                        
                        var firstItem = order.orderItems && order.orderItems.length > 0 ? order.orderItems[0] : null;
                        var imageSrc = firstItem ? '${pageContext.request.contextPath}' + firstItem.productImage : '${pageContext.request.contextPath}/product/goods1.png';
                        var productName = firstItem ? firstItem.productName : '订单商品';
                        
                        html += '<div class="order-item" onclick="location.href=\'${pageContext.request.contextPath}/order/detail?id=' + order.id + '\'">';
                        html += '  <div class="order-content">';
                        html += '    <img src="' + imageSrc + '" alt="商品图片" class="order-image">';
                        html += '    <div class="order-details">';
                        html += '      <p class="order-name">' + productName + '</p>';
                        html += '      <p class="order-time">下单时间：' + formatDate(order.createTime) + '</p>';
                        html += '    </div>';
                        html += '  </div>';
                        html += '  <div class="order-status-info">';
                        html += '    <p class="order-status ' + statusClass + '">' + statusText + '</p>';
                        html += '    <p class="order-price">¥' + order.totalAmount.toFixed(2) + '</p>';
                        html += '  </div>';
                        html += '</div>';
                    });
                    document.getElementById('recentOrders').innerHTML = html;
                }
            })
            .catch(function(err) {
                console.error('加载近期订单失败', err);
            });
    }
    
    // 格式化日期
    function formatDate(dateStr) {
        var date = new Date(dateStr);
        var year = date.getFullYear();
        var month = ('0' + (date.getMonth() + 1)).slice(-2);
        var day = ('0' + date.getDate()).slice(-2);
        var hour = ('0' + date.getHours()).slice(-2);
        var minute = ('0' + date.getMinutes()).slice(-2);
        return year + '-' + month + '-' + day + ' ' + hour + ':' + minute;
    }
    
    // 页面加载时执行
    window.addEventListener('load', function() {
        loadOrderStats();
        loadRecentOrders();
    });
</script>
""