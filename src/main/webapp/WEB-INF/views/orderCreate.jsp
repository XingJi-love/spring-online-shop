<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="确认订单" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .order-container {
        max-width: 1000px;
        margin: 0 auto;
    }
    
    .page-header {
        margin-bottom: 30px;
    }
    
    .page-header h1 {
        font-size: 28px;
        font-weight: 600;
        color: #333;
    }
    
    .order-section {
        background: #fff;
        border-radius: 12px;
        padding: 30px;
        margin-bottom: 20px;
    }
    
    .section-title {
        font-size: 18px;
        font-weight: 600;
        color: #333;
        margin-bottom: 20px;
        padding-bottom: 12px;
        border-bottom: 2px solid #f5f5f5;
    }
    
    .address-form {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
    }
    
    .form-group {
        display: flex;
        flex-direction: column;
    }
    
    .form-group.full-width {
        grid-column: 1 / -1;
    }
    
    .form-label {
        font-size: 14px;
        font-weight: 500;
        color: #666;
        margin-bottom: 8px;
    }
    
    .form-input {
        height: 44px;
        padding: 0 16px;
        border: 1px solid #e5e5e5;
        border-radius: 8px;
        font-size: 15px;
        transition: all 0.2s;
    }
    
    .form-input:focus {
        outline: none;
        border-color: #27ba9b;
        box-shadow: 0 0 0 3px rgba(39, 186, 155, 0.1);
    }
    
    textarea.form-input {
        height: 100px;
        padding: 12px 16px;
        resize: vertical;
    }
    
    .product-list {
        display: flex;
        flex-direction: column;
        gap: 16px;
    }
    
    .product-item {
        display: flex;
        gap: 16px;
        padding: 16px;
        background: #fafafa;
        border-radius: 8px;
    }
    
    .item-image {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        background: #f5f5f5;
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
    
    .item-price {
        font-size: 16px;
        color: #666;
        text-align: right;
        min-width: 100px;
    }
    
    .item-quantity {
        font-size: 14px;
        color: #999;
        text-align: right;
        min-width: 80px;
    }
    
    .order-summary {
        padding: 24px;
        background: #fafafa;
        border-radius: 8px;
    }
    
    .summary-row {
        display: flex;
        justify-content: space-between;
        margin-bottom: 12px;
        font-size: 15px;
        color: #666;
    }
    
    .summary-row.total {
        margin-top: 16px;
        padding-top: 16px;
        border-top: 2px solid #e5e5e5;
        font-size: 18px;
        font-weight: 600;
        color: #333;
    }
    
    .summary-row.total .amount {
        font-size: 24px;
        color: #ff4d4f;
    }
    
    .submit-section {
        display: flex;
        justify-content: flex-end;
        gap: 16px;
        margin-top: 30px;
        padding-bottom: 20px;
    }
    
    .btn-large {
        height: 52px;
        padding: 0 48px;
        font-size: 16px;
        font-weight: 600;
    }
</style>

<div class="main-content">
    <div class="container">
        <div class="order-container">
            <div class="page-header">
                <h1>确认订单</h1>
            </div>
            
            <form id="orderForm">
                <!-- 收货地址 -->
                <div class="order-section">
                    <h3 class="section-title">收货地址</h3>
                    <div class="address-form">
                        <div class="form-group">
                            <label class="form-label">收货人</label>
                            <input type="text" name="receiverName" class="form-input" placeholder="请输入收货人姓名" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">联系电话</label>
                            <input type="tel" name="receiverPhone" class="form-input" placeholder="请输入手机号" pattern="[0-9]{11}" required>
                        </div>
                        <div class="form-group full-width">
                            <label class="form-label">收货地址</label>
                            <input type="text" name="receiverAddress" class="form-input" placeholder="请输入详细地址" required>
                        </div>
                        <div class="form-group full-width">
                            <label class="form-label">备注信息</label>
                            <textarea name="remark" class="form-input" placeholder="选填，可以告诉我们您的特殊需求"></textarea>
                        </div>
                    </div>
                </div>
                
                <!-- 商品清单 -->
                <div class="order-section">
                    <h3 class="section-title">商品清单</h3>
                    <div class="product-list">
                        <c:forEach items="${cartList}" var="item">
                            <div class="product-item">
                                <img src="${pageContext.request.contextPath}${item.productImage}" alt="${item.productName}" class="item-image" onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                                <div class="item-info">
                                    <div class="item-name">${item.productName}</div>
                                    <div class="item-spec">新鲜优质</div>
                                </div>
                                <div class="item-price">¥<fmt:formatNumber value="${item.productPrice}" pattern="0.00"/></div>
                                <div class="item-quantity">x${item.quantity}</div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
                
                <!-- 订单汇总 -->
                <div class="order-section">
                    <h3 class="section-title">订单汇总</h3>
                    <div class="order-summary">
                        <div class="summary-row">
                            <span>商品总额</span>
                            <span id="goodsAmount">¥0.00</span>
                        </div>
                        <div class="summary-row">
                            <span>运费</span>
                            <span>¥0.00</span>
                        </div>
                        <div class="summary-row total">
                            <span>应付总额</span>
                            <span class="amount" id="totalAmount">¥0.00</span>
                        </div>
                    </div>
                </div>
                
                <div class="submit-section">
                    <button type="button" class="btn btn-secondary btn-large" onclick="history.back()">返回购物车</button>
                    <button type="submit" class="btn btn-primary btn-large">提交订单</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    // 计算总金额
    function calculateTotal() {
        let total = 0;
        <c:forEach items="${cartList}" var="item">
            total += ${item.productPrice} * ${item.quantity};
        </c:forEach>
        
        document.getElementById('goodsAmount').textContent = '¥' + total.toFixed(2);
        document.getElementById('totalAmount').textContent = '¥' + total.toFixed(2);
    }
    
    // 页面加载时计算总额
    calculateTotal();
    
    // 提交订单
    document.getElementById('orderForm').onsubmit = function(e) {
        e.preventDefault();
        
        const formData = new FormData(this);
        const data = {
            receiverName: formData.get('receiverName'),
            receiverPhone: formData.get('receiverPhone'),
            receiverAddress: formData.get('receiverAddress'),
            remark: formData.get('remark')
        };
        
        fetch('${pageContext.request.contextPath}/order/create', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(data)
        })
        .then(res => res.json())
        .then(result => {
            if (result.success) {
                alert('订单创建成功！');
                location.href = '${pageContext.request.contextPath}/order/list';
            } else {
                alert(result.message);
            }
        })
        .catch(err => {
            console.error('创建订单失败', err);
            alert('创建失败，请重试');
        });
    };
</script>