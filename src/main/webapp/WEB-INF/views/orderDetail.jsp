<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="订单详情" scope="request"/>
<jsp:include page="common/header.jsp"/>

<div class="main-content">
    <style>
    .order-detail-container {
        max-width: 1000px;
        margin: 40px auto;
        padding: 0 20px;
    }
    
    .page-header {
        margin-bottom: 30px;
    }
    
    .page-header h1 {
        font-size: 28px;
        font-weight: 600;
        color: #333;
    }
    
    .detail-section {
        background: #fff;
        border-radius: 12px;
        padding: 30px;
        margin-bottom: 20px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    }
    
    .section-title {
        font-size: 18px;
        font-weight: 600;
        color: #333;
        margin-bottom: 20px;
        padding-bottom: 12px;
        border-bottom: 2px solid #f5f5f5;
    }
    
    .status-timeline {
        display: flex;
        justify-content: space-between;
        padding: 30px 0;
        position: relative;
    }
    
    .status-timeline::before {
        content: '';
        position: absolute;
        top: 20px;
        left: 10%;
        right: 10%;
        height: 2px;
        background: #e5e5e5;
    }
    
    .timeline-item {
        flex: 1;
        text-align: center;
        position: relative;
    }
    
    .timeline-icon {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: #e5e5e5;
        color: #999;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 12px;
        position: relative;
        z-index: 1;
    }
    
    .timeline-item.active .timeline-icon {
        background: #27ba9b;
        color: #fff;
    }
    
    .timeline-label {
        font-size: 14px;
        color: #999;
    }
    
    .timeline-item.active .timeline-label {
        color: #27ba9b;
        font-weight: 600;
    }
    
    .info-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
    }
    
    .info-item {
        padding: 16px;
        background: #fafafa;
        border-radius: 8px;
    }
    
    .info-label {
        font-size: 13px;
        color: #999;
        margin-bottom: 6px;
    }
    
    .info-value {
        font-size: 15px;
        color: #333;
        font-weight: 500;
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
        padding: 16px;
        background: #fafafa;
        border-radius: 8px;
    }
    
    .item-image {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        flex-shrink: 0;
    }
    
    .item-info {
        flex: 1;
    }
    
    .item-name {
        font-size: 15px;
        font-weight: 500;
        color: #333;
        margin-bottom: 8px;
    }
    
    .item-spec {
        font-size: 13px;
        color: #999;
    }
    
    .item-quantity {
        font-size: 14px;
        color: #999;
        text-align: center;
        min-width: 60px;
    }
    
    .item-price {
        font-size: 16px;
        color: #ff4d4f;
        font-weight: 600;
        text-align: right;
        min-width: 100px;
    }
    
    .total-section {
        text-align: right;
        padding: 20px;
        background: #fafafa;
        border-radius: 8px;
        margin-top: 20px;
    }
    
    .total-label {
        font-size: 16px;
        color: #666;
        margin-bottom: 8px;
    }
    
    .total-amount {
        font-size: 28px;
        font-weight: 700;
        color: #ff4d4f;
    }
    
    .back-btn {
        padding: 12px 48px;
        background: #fff;
        border: 1px solid #e5e5e5;
        border-radius: 6px;
        cursor: pointer;
        font-size: 14px;
        color: #666;
        transition: all 0.2s;
    }
    
    .back-btn:hover {
        border-color: #27ba9b;
        color: #27ba9b;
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
    </style>
    
    <div class="order-detail-container">
            <div class="page-header">
                <h1>订单详情</h1>
            </div>
            
            <!-- 订单状态 -->
            <div class="detail-section">
                <h3 class="section-title">订单状态</h3>
                <div class="status-timeline">
                    <div class="timeline-item ${order.status >= 0 ? 'active' : ''}">
                        <div class="timeline-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M9 11L12 14L22 4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                <path d="M21 12V19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21H5C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19V5C3 4.46957 3.21071 3.96086 3.58579 3.58579C3.96086 3.21071 4.46957 3 5 3H16" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                        </div>
                        <div class="timeline-label">提交订单</div>
                    </div>
                    <div class="timeline-item ${order.status >= 1 ? 'active' : ''}">
                        <div class="timeline-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="2"/>
                                <path d="M12 6V12L16 14" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                            </svg>
                        </div>
                        <div class="timeline-label">待发货</div>
                    </div>
                    <div class="timeline-item ${order.status >= 2 ? 'active' : ''}">
                        <div class="timeline-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <rect x="1" y="3" width="15" height="13" stroke="currentColor" stroke-width="2"/>
                                <path d="M16 8H20L23 11V16H16V8Z" stroke="currentColor" stroke-width="2" stroke-linejoin="round"/>
                                <circle cx="5.5" cy="18.5" r="2.5" stroke="currentColor" stroke-width="2"/>
                                <circle cx="18.5" cy="18.5" r="2.5" stroke="currentColor" stroke-width="2"/>
                            </svg>
                        </div>
                        <div class="timeline-label">配送中</div>
                    </div>
                    <div class="timeline-item ${order.status >= 3 ? 'active' : ''}">
                        <div class="timeline-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M22 11.08V12C21.9988 14.1564 21.3005 16.2547 20.0093 17.9818C18.7182 19.709 16.9033 20.9725 14.8354 21.5839C12.7674 22.1953 10.5573 22.1219 8.53447 21.3746C6.51168 20.6273 4.78465 19.2461 3.61096 17.4371C2.43727 15.628 1.87979 13.4881 2.02168 11.3363C2.16356 9.18455 2.99721 7.13631 4.39828 5.49706C5.79935 3.85781 7.69279 2.71537 9.79619 2.24013C11.8996 1.7649 14.1003 1.98232 16.07 2.85999" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                <path d="M22 4L12 14.01L9 11.01" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                        </div>
                        <div class="timeline-label">已完成</div>
                    </div>
                </div>
            </div>
            
            <!-- 订单信息 -->
            <div class="detail-section">
                <h3 class="section-title">订单信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">订单编号</div>
                        <div class="info-value">${order.orderNo}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">下单时间</div>
                        <div class="info-value"><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">下单用户</div>
                        <div class="info-value">${not empty order.userRealName ? order.userRealName : order.username}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">订单状态</div>
                        <div class="info-value">${order.statusText}</div>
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
            
            <!-- 商品清单 -->
            <div class="detail-section">
                <h3 class="section-title">商品清单</h3>
                <div class="product-list">
                    <c:forEach items="${order.orderItems}" var="item">
                        <div class="product-item">
                            <img src="${pageContext.request.contextPath}${item.productImage}" alt="${item.productName}" class="item-image" onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                            <div class="item-info">
                                <div class="item-name">${item.productName}</div>
                                <div class="item-spec">单价: ¥<fmt:formatNumber value="${item.price}" pattern="0.00"/></div>
                            </div>
                            <div class="item-quantity">x${item.quantity}</div>
                            <div class="item-price">¥<fmt:formatNumber value="${item.subtotal}" pattern="0.00"/></div>
                        </div>
                    </c:forEach>
                </div>
                
                <div class="total-section">
                    <div class="total-label">订单总额</div>
                    <div class="total-amount">¥<fmt:formatNumber value="${order.totalAmount}" pattern="0.00"/></div>
                </div>
            </div>
            
            <div style="text-align: center; margin-top: 30px; padding-bottom: 40px;">
                <c:if test="${order.status == 0}">
                    <button class="back-btn" style="background: #27ba9b; color: #fff; border-color: #27ba9b; margin-right: 12px;" onclick="payOrder(${order.id})">立即付款</button>
                </c:if>
                <button class="back-btn" onclick="history.back()">返回订单列表</button>
            </div>
        </div>
    </div>
</div>

<script>
    // 支付订单
    function payOrder(orderId) {
        // 获取订单金额
        var amountText = document.querySelector('.total-amount').textContent;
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
                location.href = '${pageContext.request.contextPath}/order/list';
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
</script>