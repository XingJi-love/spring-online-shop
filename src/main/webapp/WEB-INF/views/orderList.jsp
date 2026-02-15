<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="我的订单" scope="request"/>
<jsp:include page="common/header.jsp"/>

<div class="main-content">
    <style>
        .order-page-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .page-header {
            margin-bottom: 32px;
        }
        
        .page-title {
            font-size: 32px;
            font-weight: 700;
            color: #333;
            margin-bottom: 8px;
        }
        
        .page-subtitle {
            font-size: 14px;
            color: #999;
        }
        
        .order-tabs {
            background: #fff;
            border-radius: 12px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            overflow: hidden;
        }
        
        .tabs-nav {
            display: flex;
            border-bottom: 1px solid #f0f0f0;
            padding: 0 24px;
        }
        
        .tab-item {
            padding: 14px 24px;
            font-size: 14px;
            color: #666;
            background: none;
            border: none;
            border-bottom: 2px solid transparent;
            cursor: pointer;
            transition: all 0.2s;
            position: relative;
        }
        
        .tab-item:hover {
            color: #27ba9b;
        }
        
        .tab-item.active {
            color: #27ba9b;
            font-weight: 600;
            border-bottom-color: #27ba9b;
        }
        
        .order-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .order-card {
            background: #fff;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }
        
        .order-card:hover {
            box-shadow: 0 4px 16px rgba(0,0,0,0.08);
            transform: translateY(-2px);
        }
        
        .order-card.status-0 { border-left-color: #ff4d4f; }
        .order-card.status-1 { border-left-color: #faad14; }
        .order-card.status-2 { border-left-color: #27ba9b; }
        .order-card.status-3 { border-left-color: #1890ff; }
        .order-card.status-4 { border-left-color: #d9d9d9; opacity: 0.75; }
        
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .order-meta {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        
        .status-badge {
            display: inline-flex;
            align-items: center;
            font-size: 12px;
            font-weight: 600;
            color: #fff;
            padding: 4px 12px;
            border-radius: 12px;
        }
        
        .status-badge.status-0 { background: #ff4d4f; }
        .status-badge.status-1 { background: #faad14; }
        .status-badge.status-2 { background: #27ba9b; }
        .status-badge.status-3 { background: #1890ff; }
        .status-badge.status-4 { background: #d9d9d9; }
        
        .order-info {
            font-size: 13px;
            color: #999;
        }
        
        .order-info strong {
            color: #666;
            font-weight: 500;
        }
        
        .order-status-tip {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            font-weight: 600;
        }
        
        .order-status-tip.status-0 { color: #ff4d4f; }
        .order-status-tip.status-2 { color: #27ba9b; }
        
        .order-status-tip svg {
            width: 16px;
            height: 16px;
            fill: currentColor;
        }
        
        .order-body {
            margin-bottom: 20px;
        }
        
        .product-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        
        .product-item {
            display: flex;
            gap: 16px;
            align-items: center;
        }
        
        .product-image {
            width: 90px;
            height: 90px;
            border-radius: 8px;
            object-fit: cover;
            background: #f5f5f5;
            flex-shrink: 0;
        }
        
        .product-image.grayscale {
            filter: grayscale(100%);
            opacity: 0.6;
        }
        
        .product-details {
            flex: 1;
            min-width: 0;
        }
        
        .product-name {
            font-size: 15px;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        
        .product-specs {
            display: flex;
            gap: 16px;
            font-size: 13px;
            color: #999;
        }
        
        .product-price-section {
            text-align: right;
            min-width: 120px;
        }
        
        .product-price {
            font-size: 20px;
            font-weight: 700;
            color: #ff4d4f;
            margin-bottom: 4px;
        }
        
        .product-quantity {
            font-size: 12px;
            color: #999;
        }
        
        .order-total {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 8px;
            padding: 16px 0;
            border-top: 1px solid #f0f0f0;
            margin-top: 16px;
        }
        
        .total-label {
            font-size: 14px;
            color: #666;
        }
        
        .total-amount {
            font-size: 24px;
            font-weight: 700;
            color: #ff4d4f;
        }
        
        .shipping-note {
            font-size: 12px;
            color: #999;
            margin-left: 8px;
        }
        
        .order-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 16px;
            border-top: 1px solid #f0f0f0;
        }
        
        .order-extra-info {
            font-size: 13px;
            color: #999;
        }
        
        .order-actions {
            display: flex;
            gap: 12px;
        }
        
        .order-btn {
            padding: 10px 24px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            border: 1px solid #e5e5e5;
            background: #fff;
            color: #999;
        }
        
        .order-btn:hover {
            background: #f7f7f7;
            border-color: #27ba9b;
            color: #27ba9b;
        }
        
        .order-btn.btn-primary {
            background: #27ba9b;
            color: #fff;
            border-color: #27ba9b;
            font-weight: 600;
        }
        
        .order-btn.btn-primary:hover {
            background: #1fa883;
            border-color: #1fa883;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
        }
        
        .order-btn.btn-secondary {
            background: rgba(39, 186, 155, 0.1);
            color: #27ba9b;
            border-color: transparent;
        }
        
        .order-btn.btn-secondary:hover {
            background: rgba(39, 186, 155, 0.2);
        }
        
        .order-btn.btn-danger {
            color: #999;
            border-color: #e5e5e5;
        }
        
        .order-btn.btn-danger:hover {
            border-color: #ff4d4f;
            color: #ff4d4f;
            background: #fff1f0;
        }
        
        .empty-state {
            padding: 80px 20px;
            text-align: center;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }
        
        .empty-icon {
            width: 100px;
            height: 100px;
            background: #f5f5f5;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        
        .empty-icon svg {
            width: 50px;
            height: 50px;
            fill: #ccc;
        }
        
        .empty-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }
        
        .empty-desc {
            font-size: 14px;
            color: #999;
            margin-bottom: 24px;
        }
        
        .empty-btn {
            padding: 12px 32px;
            background: #27ba9b;
            color: #fff;
            border: none;
            border-radius: 24px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .empty-btn:hover {
            background: #1fa883;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(39, 186, 155, 0.4);
        }
        
        .pagination {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 40px;
        }
        
        .page-btn {
            min-width: 40px;
            height: 40px;
            padding: 0 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 20px;
            background: #fff;
            border: 1px solid #e5e5e5;
            color: #666;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .page-btn:hover:not(:disabled) {
            color: #27ba9b;
            border-color: #27ba9b;
            transform: translateY(-1px);
        }
        
        .page-btn.active {
            background: #27ba9b;
            color: #fff;
            border-color: #27ba9b;
            font-weight: 600;
        }
        
        .page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        
        .page-btn svg {
            width: 18px;
            height: 18px;
            fill: currentColor;
        }
        
        .page-dots {
            color: #999;
            padding: 0 8px;
        }
        
        /* 支付弹窗样式 */
        #paymentModal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            z-index: 9999;
        }
        
        .payment-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(4px);
        }
        
        .payment-dialog {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: #fff;
            border-radius: 16px;
            width: 90%;
            max-width: 480px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: modalSlideIn 0.3s ease-out;
        }
        
        @keyframes modalSlideIn {
            from {
                opacity: 0;
                transform: translate(-50%, -45%);
            }
            to {
                opacity: 1;
                transform: translate(-50%, -50%);
            }
        }
        
        .payment-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 24px 24px 20px;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .payment-header h3 {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin: 0;
        }
        
        .close-btn {
            width: 32px;
            height: 32px;
            border: none;
            background: #f5f5f5;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }
        
        .close-btn:hover {
            background: #e5e5e5;
            transform: rotate(90deg);
        }
        
        .close-btn svg {
            stroke: #666;
        }
        
        .payment-body {
            padding: 24px;
        }
        
        .payment-amount {
            text-align: center;
            padding: 20px 0;
            margin-bottom: 24px;
        }
        
        .amount-label {
            font-size: 14px;
            color: #999;
            margin-bottom: 8px;
        }
        
        .amount-value {
            font-size: 36px;
            font-weight: 700;
            color: #27ba9b;
        }
        
        .payment-methods {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-bottom: 24px;
        }
        
        .payment-method {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 16px;
            border: 2px solid #e5e5e5;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .payment-method:hover {
            border-color: #27ba9b;
            background: #f0fdf9;
        }
        
        .payment-method.active {
            border-color: #27ba9b;
            background: #f0fdf9;
        }
        
        .method-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        
        .method-icon-wrapper {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            overflow: hidden;
        }
        
        .method-icon-img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }
        
        .method-info {
            flex: 1;
        }
        
        .method-name {
            font-size: 15px;
            font-weight: 600;
            color: #333;
            margin-bottom: 4px;
        }
        
        .method-desc {
            font-size: 12px;
            color: #999;
        }
        
        .method-radio {
            width: 20px;
            height: 20px;
            border: 2px solid #d9d9d9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }
        
        .payment-method.active .method-radio {
            border-color: #27ba9b;
        }
        
        .radio-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #27ba9b;
            transform: scale(0);
            transition: transform 0.2s;
        }
        
        .payment-method.active .radio-dot {
            transform: scale(1);
        }
        
        .qrcode-section {
            text-align: center;
            padding: 24px;
            background: #fafafa;
            border-radius: 12px;
            margin-bottom: 24px;
        }
        
        .qrcode-container {
            width: 200px;
            height: 200px;
            margin: 0 auto 16px;
            background: #fff;
            border-radius: 12px;
            padding: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }
        
        .qrcode-container img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }
        
        .qrcode-tip {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            font-size: 13px;
            color: #999;
        }
        
        .confirm-pay-btn {
            width: 100%;
            padding: 16px;
            background: #27ba9b;
            color: #fff;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            margin-bottom: 16px;
        }
        
        .confirm-pay-btn:hover {
            background: #1fa883;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(39, 186, 155, 0.4);
        }
        
        .payment-footer {
            text-align: center;
            font-size: 12px;
            color: #999;
        }
        
        .payment-footer a {
            text-decoration: none;
        }
        
        @media (max-width: 768px) {
            .order-page-container {
                padding: 20px 16px;
            }
            
            .page-title {
                font-size: 24px;
            }
            
            .tabs-nav {
                overflow-x: auto;
                padding: 0 16px;
            }
            
            .tab-item {
                padding: 14px 16px;
                white-space: nowrap;
            }
            
            .order-card {
                padding: 16px;
            }
            
            .product-item {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .product-price-section {
                width: 100%;
                text-align: left;
            }
            
            .order-footer {
                flex-direction: column;
                gap: 12px;
                align-items: flex-start;
            }
            
            .order-actions {
                width: 100%;
                flex-wrap: wrap;
            }
            
            .order-btn {
                flex: 1;
                min-width: 100px;
            }
            
            .payment-dialog {
                width: 95%;
                max-height: 90vh;
                overflow-y: auto;
            }
            
            .payment-body {
                padding: 20px 16px;
            }
            
            .qrcode-container {
                width: 180px;
                height: 180px;
            }
        }
    </style>

    
    <div class="order-page-container">
        <!-- 页面标题 -->
        <div class="page-header">
            <h1 class="page-title">我的订单</h1>
            <p class="page-subtitle">查看和管理您的所有订单</p>
        </div>
        
        <!-- 订单状态标签 -->
        <div class="order-tabs">
            <div class="tabs-nav">
                <button class="tab-item active" data-status="">全部订单</button>
                <button class="tab-item" data-status="0">待付款</button>
                <button class="tab-item" data-status="1">待发货</button>
                <button class="tab-item" data-status="2">待收货</button>
                <button class="tab-item" data-status="3">已完成</button>
                <button class="tab-item" data-status="4">已取消</button>
            </div>
        </div>
        
        <!-- 订单列表 -->
        <div class="order-list">
            <c:choose>
                <c:when test="${not empty pageBean.list}">
                    <c:forEach items="${pageBean.list}" var="order">
                        <div class="order-card status-${order.status}">
                            <!-- 订单头部 -->
                            <div class="order-header">
                                <div class="order-meta">
                                    <span class="status-badge status-${order.status}">
                                        <c:choose>
                                            <c:when test='${order.status == 0}'>待付款</c:when>
                                            <c:when test='${order.status == 1}'>待发货</c:when>
                                            <c:when test='${order.status == 2}'>待收货</c:when>
                                            <c:when test='${order.status == 3}'>已完成</c:when>
                                            <c:otherwise>已取消</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <span class="order-info">订单编号: <strong>${order.id}</strong></span>
                                    <span class="order-info">下单时间: <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/></span>
                                </div>
                                <c:if test="${order.status == 0}">
                                    <div class="order-status-tip status-0">
                                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                            <path d="M11.99 2C6.47 2 2 6.48 2 12s4.47 10 9.99 10C17.52 22 22 17.52 22 12S17.52 2 11.99 2zM12 20c-4.42 0-8-3.58-8-8s3.58-8 8-8 8 3.58 8 8-3.58 8-8 8zm.5-13H11v6l5.25 3.15.75-1.23-4.5-2.67z"/>
                                        </svg>
                                        请尽快支付
                                    </div>
                                </c:if>
                                <c:if test="${order.status == 2}">
                                    <div class="order-status-tip status-2">
                                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                            <path d="M18 18.5c.83 0 1.5-.67 1.5-1.5s-.67-1.5-1.5-1.5-1.5.67-1.5 1.5.67 1.5 1.5 1.5zm1.5-9H17V12h4.46L19.5 9.5zM6 18.5c.83 0 1.5-.67 1.5-1.5s-.67-1.5-1.5-1.5-1.5.67-1.5 1.5.67 1.5 1.5 1.5zM20 8l3 4v5h-2c0 1.66-1.34 3-3 3s-3-1.34-3-3H9c0 1.66-1.34 3-3 3s-3-1.34-3-3H1V6c0-1.11.89-2 2-2h14v4h3zM3 6v9h.76c.55-.61 1.35-1 2.24-1 .89 0 1.69.39 2.24 1H15V6H3z"/>
                                        </svg>
                                        正在配送中
                                    </div>
                                </c:if>
                            </div>

                            <!-- 订单商品 -->
                            <div class="order-body">
                                <div class="product-list">
                                    <c:forEach items="${order.orderItems}" var="item" varStatus="status">
                                        <div class="product-item">
                                            <img src="${pageContext.request.contextPath}${item.productImage}" 
                                                 alt="${item.productName}" 
                                                 class="product-image ${order.status == 4 ? 'grayscale' : ''}">
                                            <div class="product-details">
                                                <div class="product-name">${item.productName}</div>
                                                <div class="product-specs">
                                                    <span>数量: x${item.quantity}</span>
                                                    <span>单价: ¥<fmt:formatNumber value="${item.price}" pattern="0.00"/></span>
                                                </div>
                                            </div>
                                            <div class="product-price-section">
                                                <div class="product-price">¥<fmt:formatNumber value="${item.subtotal}" pattern="0.00"/></div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                                
                                <!-- 订单总计 -->
                                <div class="order-total">
                                    <span class="total-label">订单总额:</span>
                                    <span class="total-amount">¥<fmt:formatNumber value="${order.totalAmount}" pattern="0.00"/></span>
                                    <span class="shipping-note">(含运费 ¥0.00)</span>
                                </div>
                            </div>
                            
                            <!-- 订单操作 -->
                            <div class="order-footer">
                                <div class="order-extra-info">
                                    <c:if test="${not empty order.receiverAddress}">
                                        收货地址: ${order.receiverAddress}
                                    </c:if>
                                </div>
                                <div class="order-actions">
                                    <c:choose>
                                        <c:when test="${order.status == 0}">
                                            <button class="order-btn btn-danger" onclick="cancelOrder(${order.id})">取消订单</button>
                                            <button class="order-btn" onclick="viewDetail(${order.id})">查看详情</button>
                                            <button class="order-btn btn-primary" onclick="payOrder(${order.id})">立即付款</button>
                                        </c:when>
                                        <c:when test="${order.status == 1}">
                                            <button class="order-btn" onclick="viewDetail(${order.id})">查看详情</button>
                                        </c:when>
                                        <c:when test="${order.status == 2}">
                                            <button class="order-btn" onclick="viewLogistics(${order.id})">查看物流</button>
                                            <button class="order-btn" onclick="viewDetail(${order.id})">查看详情</button>
                                            <button class="order-btn btn-primary" onclick="confirmReceipt(${order.id})">确认收货</button>
                                        </c:when>
                                        <c:when test="${order.status == 3}">
                                            <button class="order-btn" onclick="viewDetail(${order.id})">查看详情</button>
                                        </c:when>
                                        <c:when test="${order.status == 4}">
                                            <button class="order-btn btn-danger" onclick="deleteOrder(${order.id})">删除订单</button>
                                            <button class="order-btn btn-secondary" onclick="buyAgain(${order.id})">再次购买</button>
                                        </c:when>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <!-- 空状态 -->
                    <div class="empty-state">
                        <div class="empty-icon">
                            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                            </svg>
                        </div>
                        <h3 class="empty-title">暂无相关订单</h3>
                        <p class="empty-desc">您还没有任何订单，快去商城逛逛吧</p>
                        <button class="empty-btn" onclick="location.href='${pageContext.request.contextPath}/'">去购物</button>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- 分页 -->
        <c:if test="${pageBean.totalPage > 1}">
            <div class="pagination">
                <button class="page-btn" onclick="goPage(${pageBean.currentPage - 1})" ${pageBean.currentPage == 1 ? 'disabled' : ''}>
                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M15.41 7.41L14 6l-6 6 6 6 1.41-1.41L10.83 12z"/>
                    </svg>
                </button>
                
                <c:forEach begin="1" end="${pageBean.totalPage}" var="i">
                    <c:if test="${i <= 3 || i > pageBean.totalPage - 1 || (i >= pageBean.currentPage - 1 && i <= pageBean.currentPage + 1)}">
                        <button class="page-btn ${i == pageBean.currentPage ? 'active' : ''}" onclick="goPage(${i})">${i}</button>
                    </c:if>
                    <c:if test="${i == 3 && pageBean.currentPage > 4}">
                        <span class="page-dots">...</span>
                    </c:if>
                    <c:if test="${i == pageBean.currentPage + 1 && i < pageBean.totalPage - 1}">
                        <span class="page-dots">...</span>
                    </c:if>
                </c:forEach>
                
                <button class="page-btn" onclick="goPage(${pageBean.currentPage + 1})" ${pageBean.currentPage == pageBean.totalPage ? 'disabled' : ''}>
                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
                    </svg>
                </button>
            </div>
        </c:if>
    </div>
</div>

<script>
    // 页面加载时根据URL参数设置active标签
    (function() {
        var urlParams = new URLSearchParams(window.location.search);
        var currentStatus = urlParams.get('status') || '';
        
        // 移除所有active类
        document.querySelectorAll('.tab-item').forEach(function(item) {
            item.classList.remove('active');
        });
        
        // 找到匹配的标签并添加active类
        document.querySelectorAll('.tab-item').forEach(function(item) {
            if (item.dataset.status === currentStatus) {
                item.classList.add('active');
            }
        });
    })();
    
    // 标签页切换
    document.querySelectorAll('.tab-item').forEach(function(btn) {
        btn.addEventListener('click', function() {
            // 移除所有active类
            document.querySelectorAll('.tab-item').forEach(function(item) {
                item.classList.remove('active');
            });
            // 添加active类到当前按钮
            this.classList.add('active');
            
            var status = this.dataset.status;
            location.href = '${pageContext.request.contextPath}/order/list?status=' + status;
        });
    });

    // 分页
    function goPage(page) {
        if (page < 1) return;
        var urlParams = new URLSearchParams(window.location.search);
        urlParams.set('page', page);
        location.href = '${pageContext.request.contextPath}/order/list?' + urlParams.toString();
    }

    // 查看详情
    function viewDetail(orderId) {
        location.href = '${pageContext.request.contextPath}/order/detail?id=' + orderId;
    }

    // 支付订单
    function payOrder(orderId) {
        // 获取订单金额
        var orderCard = event.target.closest('.order-card');
        var amountText = orderCard.querySelector('.total-amount').textContent;
        var amount = amountText.replace('¥', '').trim();
        
        // 显示支付弹窗
        showPaymentModal(orderId, amount);
    }
    
    // 显示支付弹窗
    function showPaymentModal(orderId, amount) {
        var modal = document.getElementById('paymentModal');
        if (!modal) {
            // 创建弹窗
            modal = document.createElement('div');
            modal.id = 'paymentModal';
            modal.setAttribute('data-order-id', orderId);
            modal.innerHTML = `
                <div class="payment-overlay" onclick="closePaymentModal()"></div>
                <div class="payment-dialog">
                    <div class="payment-header">
                        <h3>支付订单</h3>
                        <button class="close-btn" onclick="closePaymentModal()">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M18 6L6 18M6 6L18 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                            </svg>
                        </button>
                    </div>
                    <div class="payment-body">
                        <div class="payment-amount">
                            <div class="amount-label">支付金额</div>
                            <div class="amount-value">¥<span id="payAmount">` + amount + `</span></div>
                        </div>
                        
                        <div class="payment-methods">
                            <div class="payment-method active" data-method="wechat" onclick="selectPaymentMethod('wechat')">
                                <div class="method-icon-wrapper">
                                    <img src="${pageContext.request.contextPath}/img/WeChat.svg" alt="微信支付" class="method-icon-img">
                                </div>
                                <div class="method-info">
                                    <div class="method-name">微信支付</div>
                                    <div class="method-desc">亿万用户的选择，更快更安全</div>
                                </div>
                                <div class="method-radio">
                                    <div class="radio-dot"></div>
                                </div>
                            </div>
                            
                            <div class="payment-method" data-method="alipay" onclick="selectPaymentMethod('alipay')">
                                <div class="method-icon-wrapper">
                                    <img src="${pageContext.request.contextPath}/img/AliPay.svg" alt="支付宝支付" class="method-icon-img">
                                </div>
                                <div class="method-info">
                                    <div class="method-name">支付宝支付</div>
                                    <div class="method-desc">支付就用支付宝</div>
                                </div>
                                <div class="method-radio">
                                    <div class="radio-dot"></div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="qrcode-section">
                            <div class="qrcode-container">
                                <img id="paymentQrcode" src="${pageContext.request.contextPath}/img/WeChat.png" alt="支付二维码">
                            </div>
                            <div class="qrcode-tip">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z" fill="#999"/>
                                </svg>
                                <span id="qrcodeTip">请使用微信扫码完成支付</span>
                            </div>
                        </div>
                        
                        <button class="confirm-pay-btn" onclick="confirmPayment()">
                            确认支付 ¥<span id="confirmAmount">` + amount + `</span>
                        </button>
                        
                        <div class="payment-footer">
                            点击确认支付后请扫码完成支付 <a href="#" style="color: #27ba9b;">《支付协议》</a>
                        </div>
                    </div>
                </div>
            `;
            document.body.appendChild(modal);
        } else {
            modal.setAttribute('data-order-id', orderId);
            document.getElementById('payAmount').textContent = amount;
            document.getElementById('confirmAmount').textContent = amount;
        }
        
        modal.style.display = 'block';
        document.body.style.overflow = 'hidden';
    }
    
    // 关闭支付弹窗
    function closePaymentModal() {
        var modal = document.getElementById('paymentModal');
        if (modal) {
            modal.style.display = 'none';
            document.body.style.overflow = '';
        }
    }
    
    // 选择支付方式
    function selectPaymentMethod(method) {
        // 更新选中状态
        document.querySelectorAll('.payment-method').forEach(function(el) {
            el.classList.remove('active');
        });
        event.currentTarget.classList.add('active');
        
        // 更新二维码和提示
        var qrcodeImg = document.getElementById('paymentQrcode');
        var qrcodeTip = document.getElementById('qrcodeTip');
        
        if (method === 'wechat') {
            qrcodeImg.src = '${pageContext.request.contextPath}/img/WeChat.png';
            qrcodeTip.textContent = '请使用微信扫码完成支付';
        } else if (method === 'alipay') {
            qrcodeImg.src = '${pageContext.request.contextPath}/img/AliPay.png';
            qrcodeTip.textContent = '请使用支付宝扫码完成支付';
        }
    }
    
    // 确认支付
    function confirmPayment() {
        var modal = document.getElementById('paymentModal');
        var orderId = modal.getAttribute('data-order-id');
        
        console.log('开始支付，订单ID:', orderId);
        
        if (!orderId || orderId === 'undefined') {
            alert('订单ID无效，请刷新页面后重试');
            return;
        }
        
        var confirmBtn = event.target;
        confirmBtn.disabled = true;
        confirmBtn.textContent = '支付中...';
        
        fetch('${pageContext.request.contextPath}/order/pay', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'id=' + orderId
        }).then(function(res) {
            console.log('响应状态:', res.status);
            if (!res.ok) {
                throw new Error('HTTP错误: ' + res.status);
            }
            return res.json(); 
        }).then(function(data) {
            console.log('支付响应数据:', data);
            
            confirmBtn.disabled = false;
            confirmBtn.innerHTML = '确认支付 ¥<span id="confirmAmount">' + document.getElementById('payAmount').textContent + '</span>';
            
            closePaymentModal();
            
            if(data.success) {
                alert('支付成功！订单已进入待发货状态。');
                location.reload();
            } else {
                alert(data.message || '支付失败，请重试');
            }
        }).catch(function(err) {
            console.error('支付请求失败:', err);
            confirmBtn.disabled = false;
            confirmBtn.innerHTML = '确认支付 ¥<span id="confirmAmount">' + document.getElementById('payAmount').textContent + '</span>';
            alert('网络错误：' + err.message + '，请检查网络连接后重试');
        });
    }

    // 取消订单
    function cancelOrder(orderId) {
        if(confirm('确认取消订单？此操作不可恢复。')) {
            fetch('${pageContext.request.contextPath}/order/cancel', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + orderId
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                  alert(data.message || '操作成功');
                  if(data.success) location.reload();
              })
              .catch(function(err) {
                  alert('操作失败，请重试');
              });
        }
    }

    // 确认收货
    function confirmReceipt(orderId) {
        if(confirm('确认已收到货物？')) {
            fetch('${pageContext.request.contextPath}/order/confirm', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + orderId
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                  alert(data.message || '操作成功');
                  if(data.success) location.reload();
              })
              .catch(function(err) {
                  alert('操作失败，请重试');
              });
        }
    }

    // 删除订单
    function deleteOrder(orderId) {
        if(confirm('确认删除订单？此操作不可恢复。')) {
            fetch('${pageContext.request.contextPath}/order/delete', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + orderId
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                  alert(data.message || '操作成功');
                  if(data.success) location.reload();
              })
              .catch(function(err) {
                  alert('操作失败，请重试');
              });
        }
    }

    // 查看物流
    function viewLogistics(orderId) {
        alert('物流查询功能开发中...');
        // location.href = '${pageContext.request.contextPath}/order/logistics?id=' + orderId;
    }

    // 再次购买
    function buyAgain(orderId) {
        if(confirm('确认将订单商品加入购物车？')) {
            fetch('${pageContext.request.contextPath}/order/buyAgain', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + orderId
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                  alert(data.message || '已加入购物车');
                  if(data.success) {
                      location.href = '${pageContext.request.contextPath}/cart/list';
                  }
              })
              .catch(function(err) {
                  alert('操作失败，请重试');
              });
        }
    }
</script>

</body>
</html>
