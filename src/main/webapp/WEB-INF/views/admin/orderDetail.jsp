<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单详情 - 小兔鲜儿商城后台</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-common.css">
    <style>
        /* 订单详情页特有样式 */
        .detail-card { background: var(--bg-white); border-radius: var(--radius-lg); padding: 24px; margin-bottom: 20px; box-shadow: var(--shadow-sm); }
        .card-title { font-size: 16px; font-weight: 600; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color); }
        .info-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 16px; }
        .info-item { padding: 14px 16px; background: var(--bg-light); border-radius: var(--radius-md); transition: var(--transition-fast); }
        .info-item:hover { background: rgba(24, 144, 255, 0.05); }
        .info-label { font-size: 13px; color: var(--text-muted); margin-bottom: 6px; }
        .info-value { font-size: 14px; color: var(--text-primary); font-weight: 500; }
        .product-list { display: flex; flex-direction: column; gap: 12px; }
        .product-item { display: flex; gap: 16px; padding: 16px; background: var(--bg-light); border-radius: var(--radius-md); transition: var(--transition-fast); }
        .product-item:hover { background: rgba(24, 144, 255, 0.05); }
        .item-image { width: 64px; height: 64px; object-fit: cover; border-radius: var(--radius-md); border: 1px solid var(--border-color); }
        .item-info { flex: 1; }
        .item-name { font-size: 14px; font-weight: 500; margin-bottom: 6px; color: var(--text-primary); }
        .item-spec { font-size: 12px; color: var(--text-muted); }
        .item-price { font-size: 14px; color: var(--text-secondary); text-align: right; min-width: 80px; font-weight: 500; }
        .item-quantity { font-size: 13px; color: var(--text-muted); text-align: right; min-width: 60px; }
        .total-section { text-align: right; padding: 20px; background: linear-gradient(135deg, #fff5f5 0%, #fff0f0 100%); border-radius: var(--radius-md); margin-top: 16px; }
        .total-label { font-size: 14px; color: var(--text-secondary); margin-bottom: 8px; }
        .total-amount { font-size: 28px; font-weight: 700; color: var(--danger-color); }
    </style>
</head>
<body>
    <div class="admin-layout">
        <!-- 侧边栏 -->
        <aside class="sidebar">
            <div class="logo">
                <img src="${pageContext.request.contextPath}/logo/Rabbit.svg" alt="小兔鲜儿">
                小兔鲜儿后台
            </div>
            <ul class="menu">
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/dashboard'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M3 13H11V3H3V13ZM3 21H11V15H3V21ZM13 21H21V11H13V21ZM13 3V9H21V3H13Z" fill="currentColor"/>
                    </svg>
                    控制台
                </li>
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/product/list'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <rect x="3" y="3" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                        <rect x="14" y="3" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                        <rect x="3" y="14" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                        <rect x="14" y="14" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                    </svg>
                    商品管理
                </li>
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/category/list'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M4 6H20M4 12H20M4 18H20" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                    </svg>
                    分类管理
                </li>
                <li class="menu-item active" onclick="location.href='${pageContext.request.contextPath}/admin/order/list'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <rect x="3" y="3" width="18" height="18" rx="2" stroke="currentColor" stroke-width="2"/>
                    </svg>
                    订单管理
                </li>
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/user/list'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M20 21V19C20 17.9391 19.5786 16.9217 18.8284 16.1716C18.0783 15.4214 17.0609 15 16 15H8C6.93913 15 5.92172 15.4214 5.17157 16.1716C4.42143 16.9217 4 17.9391 4 19V21" stroke="currentColor" stroke-width="2"/>
                        <circle cx="12" cy="7" r="4" stroke="currentColor" stroke-width="2"/>
                    </svg>
                    用户管理
                </li>
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M3 9L12 2L21 9V20C21 20.5304 20.7893 21.0391 20.4142 21.4142C20.0391 21.7893 19.5304 22 19 22H5C4.46957 22 3.96086 21.7893 3.58579 21.4142C3.21071 21.0391 3 20.5304 3 20V9Z" stroke="currentColor" stroke-width="2"/>
                    </svg>
                    返回前台
                </li>
            </ul>
        </aside>
        
        <main class="main-content">
            <div class="page-header">
                <h1 class="page-title">订单详情</h1>
            </div>
            
            <div class="detail-card">
                <h3 class="card-title">订单信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">订单编号</div>
                        <div class="info-value">${order.orderNo}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">订单状态</div>
                        <div class="info-value">
                            <span class="status-badge status-${order.status}">
                                <c:choose>
                                    <c:when test="${order.status == 0}">待支付</c:when>
                                    <c:when test="${order.status == 1}">待发货</c:when>
                                    <c:when test="${order.status == 2}">待收货</c:when>
                                    <c:when test="${order.status == 3}">已完成</c:when>
                                    <c:when test="${order.status == 4}">已取消</c:when>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">下单用户</div>
                        <div class="info-value">${not empty order.userRealName ? order.userRealName : order.username}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">下单时间</div>
                        <div class="info-value"><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">收货人</div>
                        <div class="info-value">${order.receiverName}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">联系电话</div>
                        <div class="info-value">${order.receiverPhone}</div>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <div class="info-label">收货地址</div>
                        <div class="info-value">${order.receiverAddress}</div>
                    </div>
                    <c:if test="${not empty order.remark}">
                        <div class="info-item" style="grid-column: 1 / -1;">
                            <div class="info-label">备注信息</div>
                            <div class="info-value">${order.remark}</div>
                        </div>
                    </c:if>
                </div>
            </div>
            
            <div class="detail-card">
                <h3 class="card-title">商品清单</h3>
                <div class="product-list">
                    <c:forEach items="${order.items}" var="item">
                        <div class="product-item">
                            <img src="${pageContext.request.contextPath}${item.productImage}" alt="${item.productName}" class="item-image" onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                            <div class="item-info">
                                <div class="item-name">${item.productName}</div>
                                <div class="item-spec">新鲜优质</div>
                            </div>
                            <div class="item-price">¥<fmt:formatNumber value="${item.price}" pattern="0.00"/></div>
                            <div class="item-quantity">x${item.quantity}</div>
                        </div>
                    </c:forEach>
                </div>
                
                <div class="total-section">
                    <div class="total-label">订单总额</div>
                    <div class="total-amount">¥<fmt:formatNumber value="${order.totalAmount}" pattern="0.00"/></div>
                </div>
            </div>
            
            <div style="text-align: center;">
                <button class="btn btn-default" onclick="history.back()">返回</button>
            </div>
        </main>
    </div>
</body>
</html>
""