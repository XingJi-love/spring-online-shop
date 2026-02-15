<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="购物车" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .cart-container {
        max-width: 1280px;
        margin: 0 auto;
        padding: 24px 40px 80px;
    }
    
    /* 面包屑导航 */
    .breadcrumb {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 16px 0;
        font-size: 13px;
    }
    
    .breadcrumb a {
        color: #65867e;
        transition: color 0.2s;
    }
    
    .breadcrumb a:hover {
        color: #27ba9b;
    }
    
    .breadcrumb-separator {
        color: #65867e;
    }
    
    .breadcrumb-current {
        color: #121716;
        font-weight: 500;
    }
    
    /* 购物车标题 */
    .cart-header {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 32px;
    }
    
    .cart-title {
        font-size: 28px;
        font-weight: 700;
        color: #121716;
    }
    
    .cart-count {
        background: #27ba9b;
        color: #fff;
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 14px;
        font-weight: 600;
    }
    
    /* 购物车表格 */
    .cart-table-wrapper {
        background: #fff;
        border-radius: 16px;
        border: 1px solid #f0f4f3;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        margin-bottom: 24px;
    }
    
    .cart-table {
        width: 100%;
        border-collapse: collapse;
    }
    
    .cart-table thead {
        background: #f8fcfb;
        border-bottom: 1px solid #f0f4f3;
    }
    
    .cart-table th {
        padding: 16px 20px;
        text-align: left;
        font-size: 13px;
        font-weight: 600;
        color: #65867e;
        text-transform: uppercase;
        letter-spacing: 0.05em;
    }
    
    .cart-table th:first-child {
        width: 50px;
        text-align: center;
    }
    
    .cart-table th:nth-child(2) {
        width: 50%;
    }
    
    .cart-table tbody tr {
        border-bottom: 1px solid #f0f4f3;
        transition: background 0.2s;
    }
    
    .cart-table tbody tr:hover {
        background: #f8fcfb;
    }
    
    .cart-table tbody tr:last-child {
        border-bottom: none;
    }
    
    .cart-table td {
        padding: 20px;
        vertical-align: middle;
    }
    
    /* 复选框 */
    .cart-checkbox {
        width: 20px;
        height: 20px;
        cursor: pointer;
        accent-color: #27ba9b;
    }
    
    /* 商品信息 */
    .product-info {
        display: flex;
        gap: 16px;
        align-items: center;
    }
    
    .product-image {
        width: 80px;
        height: 80px;
        border-radius: 12px;
        object-fit: cover;
        background: #f7f7f7;
        flex-shrink: 0;
    }
    
    .product-details {
        flex: 1;
        min-width: 0;
    }
    
    .product-name {
        font-size: 15px;
        font-weight: 600;
        color: #121716;
        margin-bottom: 4px;
        overflow: hidden;
        text-overflow: ellipsis;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
    }
    
    .product-desc {
        font-size: 12px;
        color: #65867e;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }
    
    /* 价格 */
    .product-price {
        font-size: 18px;
        font-weight: 700;
        color: #27ba9b;
    }
    
    /* 数量控制 */
    .quantity-control {
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .quantity-btn {
        width: 32px;
        height: 32px;
        border: 1px solid #e5e5e5;
        border-radius: 8px;
        background: #fff;
        color: #666;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
    }
    
    .quantity-btn:hover:not(:disabled) {
        border-color: #27ba9b;
        color: #27ba9b;
    }
    
    .quantity-btn:disabled {
        opacity: 0.3;
        cursor: not-allowed;
    }
    
    .quantity-input {
        width: 60px;
        height: 32px;
        border: 1px solid #e5e5e5;
        border-radius: 8px;
        text-align: center;
        font-size: 14px;
        font-weight: 600;
    }
    
    .quantity-input:focus {
        outline: none;
        border-color: #27ba9b;
    }
    
    /* 小计 */
    .subtotal {
        font-size: 18px;
        font-weight: 700;
        color: #121716;
    }
    
    /* 删除按钮 */
    .delete-btn {
        background: none;
        border: none;
        color: #999;
        cursor: pointer;
        padding: 8px;
        border-radius: 8px;
        transition: all 0.2s;
        position: relative;
        z-index: 1;
    }
    
    .delete-btn:hover {
        background: #fee;
        color: #ff4d4f;
    }
    
    /* 底部操作栏 */
    .cart-footer {
        position: fixed;
        bottom: 0;
        left: 0;
        right: 0;
        background: #fff;
        border-top: 1px solid #f0f4f3;
        box-shadow: 0 -4px 16px rgba(0,0,0,0.08);
        z-index: 100;
    }
    
    .cart-footer-content {
        max-width: 1280px;
        margin: 0 auto;
        padding: 20px 40px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    
    .cart-actions-left {
        display: flex;
        align-items: center;
        gap: 24px;
    }
    
    .select-all {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 14px;
        color: #121716;
        cursor: pointer;
    }
    
    .delete-selected-btn {
        background: none;
        border: none;
        color: #666;
        font-size: 14px;
        cursor: pointer;
        padding: 8px 16px;
        border-radius: 8px;
        transition: all 0.2s;
    }
    
    .delete-selected-btn:hover {
        background: #fee;
        color: #ff4d4f;
    }
    
    .cart-summary {
        display: flex;
        align-items: center;
        gap: 32px;
    }
    
    .summary-item {
        display: flex;
        align-items: baseline;
        gap: 8px;
    }
    
    .summary-label {
        font-size: 14px;
        color: #65867e;
    }
    
    .summary-value {
        font-size: 16px;
        font-weight: 600;
        color: #121716;
    }
    
    .total-price {
        font-size: 28px;
        font-weight: 900;
        color: #27ba9b;
    }
    
    .checkout-btn {
        padding: 14px 48px;
        background: #27ba9b;
        color: #fff;
        border: none;
        border-radius: 12px;
        font-size: 16px;
        font-weight: 700;
        cursor: pointer;
        transition: all 0.2s;
        box-shadow: 0 4px 16px rgba(39, 186, 155, 0.3);
    }
    
    .checkout-btn:hover {
        background: #1fa883;
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(39, 186, 155, 0.4);
    }
    
    .checkout-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
        transform: none;
    }
    
    /* 空购物车 */
    .empty-cart {
        text-align: center;
        padding: 80px 20px;
        background: #fff;
        border-radius: 16px;
        border: 1px solid #f0f4f3;
    }
    
    .empty-cart svg {
        width: 120px;
        height: 120px;
        fill: #dce5e3;
        margin-bottom: 24px;
    }
    
    .empty-cart h3 {
        font-size: 18px;
        font-weight: 600;
        color: #121716;
        margin-bottom: 8px;
    }
    
    .empty-cart p {
        font-size: 14px;
        color: #65867e;
        margin-bottom: 24px;
    }
    
    .empty-cart-btn {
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
    
    .empty-cart-btn:hover {
        background: #1fa883;
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(39, 186, 155, 0.4);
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
</style>

<div class="cart-container">
    <!-- 面包屑导航 -->
    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/">首页</a>
        <span class="breadcrumb-separator">/</span>
        <span class="breadcrumb-current">购物车</span>
    </div>
    
    <!-- 购物车标题 -->
    <div class="cart-header">
        <h1 class="cart-title">购物车</h1>
        <c:if test="${not empty cartList}">
            <span class="cart-count">${cartList.size()} 件商品</span>
        </c:if>
    </div>

    <c:choose>
        <c:when test="${not empty cartList}">
            <!-- 购物车表格 -->
            <div class="cart-table-wrapper">
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>
                                <input type="checkbox" class="cart-checkbox" id="selectAll" onchange="toggleSelectAll()">
                            </th>
                            <th>商品信息</th>
                            <th>单价</th>
                            <th>数量</th>
                            <th>小计</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${cartList}" var="cart">
                            <tr data-cart-id="${cart.id}" data-product-id="${cart.productId}" data-price="${cart.productPrice}">
                                <td style="text-align: center;">
                                    <input type="checkbox" class="cart-checkbox item-checkbox" 
                                           onchange="updateTotal()">
                                </td>
                                <td>
                                    <div class="product-info">
                                        <img class="product-image" 
                                             src="${pageContext.request.contextPath}${cart.productImage}" 
                                             alt="${cart.productName}">
                                        <div class="product-details">
                                            <div class="product-name">${cart.productName}</div>
                                            <div class="product-desc">${cart.productDescription}</div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="product-price">¥<fmt:formatNumber value="${cart.productPrice}" minFractionDigits="2" maxFractionDigits="2"/></span>
                                </td>
                                <td>
                                    <div class="quantity-control">
                                        <button class="quantity-btn" onclick="updateQuantity(${cart.id}, -1)">
                                            <svg class="icon-sm" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                                <path d="M19 13H5v-2h14v2z"/>
                                            </svg>
                                        </button>
                                        <input type="number" class="quantity-input" 
                                               value="${cart.quantity}" 
                                               min="1" 
                                               max="99"
                                               onchange="updateQuantityDirect(${cart.id}, this.value)">
                                        <button class="quantity-btn" onclick="updateQuantity(${cart.id}, 1)">
                                            <svg class="icon-sm" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                                <path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/>
                                            </svg>
                                        </button>
                                    </div>
                                </td>
                                <td>
                                    <span class="subtotal">¥<fmt:formatNumber value="${cart.productPrice * cart.quantity}" minFractionDigits="2" maxFractionDigits="2"/></span>
                                </td>
                                <td>
                                    <button class="delete-btn" onclick="deleteCartItem(${cart.id})">
                                        <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                            <path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/>
                                        </svg>
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <!-- 底部操作栏 -->
            <div class="cart-footer">
                <div class="cart-footer-content">
                    <div class="cart-actions-left">
                        <label class="select-all">
                            <input type="checkbox" class="cart-checkbox" id="selectAllBottom" onchange="toggleSelectAll()">
                            <span>全选</span>
                        </label>
                        <button class="delete-selected-btn" onclick="deleteSelected()">
                            删除选中
                        </button>
                    </div>
                    
                    <div class="cart-summary">
                        <div class="summary-item">
                            <span class="summary-label">已选商品</span>
                            <span class="summary-value" id="selectedCount">0</span>
                            <span class="summary-label">件</span>
                        </div>
                        <div class="summary-item">
                            <span class="summary-label">合计：</span>
                            <span class="total-price" id="totalPrice">¥0.00</span>
                        </div>
                        <button class="checkout-btn" onclick="checkout()" id="checkoutBtn" disabled>
                            去结算
                        </button>
                    </div>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <!-- 空购物车 -->
            <div class="empty-cart">
                <img src="${pageContext.request.contextPath}/img/cat.svg" style="width: 120px; height: 120px; opacity: 0.3;" alt="空购物车">
                <h3>购物车是空的</h3>
                <p>快去挑选心仪的商品吧</p>
                <button class="empty-cart-btn" onclick="location.href='${pageContext.request.contextPath}/'">
                    去逛逛
                </button>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    const contextPath = '${pageContext.request.contextPath}';
    
    // 全选/取消全选
    function toggleSelectAll() {
        const selectAll = document.getElementById('selectAll');
        const selectAllBottom = document.getElementById('selectAllBottom');
        const checkboxes = document.querySelectorAll('.item-checkbox');
        
        // 同步两个全选框
        selectAll.checked = selectAllBottom.checked = selectAll.checked || selectAllBottom.checked;
        
        checkboxes.forEach(function(checkbox) {
            checkbox.checked = selectAll.checked;
        });
        
        updateTotal();
    }
    
    // 更新总计
    function updateTotal() {
        const checkboxes = document.querySelectorAll('.item-checkbox:checked');
        let count = 0;
        let total = 0;
        
        checkboxes.forEach(function(checkbox) {
            const row = checkbox.closest('tr');
            const price = parseFloat(row.dataset.price);
            const quantity = parseInt(row.querySelector('.quantity-input').value);
            count++;
            total += price * quantity;
        });
        
        document.getElementById('selectedCount').textContent = count;
        document.getElementById('totalPrice').textContent = '¥' + total.toFixed(2);
        
        const checkoutBtn = document.getElementById('checkoutBtn');
        checkoutBtn.disabled = count === 0;
        
        // 更新全选框状态
        const allCheckboxes = document.querySelectorAll('.item-checkbox');
        const allChecked = allCheckboxes.length > 0 && 
                          Array.from(allCheckboxes).every(function(cb) { return cb.checked; });
        document.getElementById('selectAll').checked = allChecked;
        document.getElementById('selectAllBottom').checked = allChecked;
    }
    
    // 更新数量
    function updateQuantity(cartId, change) {
        const row = document.querySelector('tr[data-cart-id="' + cartId + '"]');
        const input = row.querySelector('.quantity-input');
        let newQuantity = parseInt(input.value) + change;
        
        if (newQuantity < 1) newQuantity = 1;
        if (newQuantity > 99) newQuantity = 99;
        
        updateQuantityDirect(cartId, newQuantity);
    }
    
    // 直接更新数量
    function updateQuantityDirect(cartId, quantity) {
        quantity = parseInt(quantity);
        if (isNaN(quantity) || quantity < 1) quantity = 1;
        if (quantity > 99) quantity = 99;
        
        fetch(contextPath + '/cart/update', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                id: cartId,
                quantity: quantity
            })
        })
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (data.success) {
                const row = document.querySelector('tr[data-cart-id="' + cartId + '"]');
                const input = row.querySelector('.quantity-input');
                input.value = quantity;
                
                const price = parseFloat(row.dataset.price);
                const subtotal = row.querySelector('.subtotal');
                subtotal.textContent = '¥' + (price * quantity).toFixed(2);
                
                updateTotal();
            } else {
                showToast(data.message || '更新失败', 'error');
            }
        })
        .catch(function(err) {
            console.error('更新数量失败', err);
            showToast('更新失败，请重试', 'error');
        });
    }
    
    // 删除购物车项
    function deleteCartItem(cartId) {
        if (!confirm('确定要删除这件商品吗？')) return;
        
        console.log('删除购物车项，ID:', cartId);
        
        fetch(contextPath + '/cart/delete/' + cartId, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            }
        })
        .then(function(res) {
            console.log('响应状态:', res.status);
            if (!res.ok) {
                throw new Error('HTTP error! status: ' + res.status);
            }
            return res.json();
        })
        .then(function(data) {
            console.log('响应数据:', data);
            if (data.success) {
                showToast('删除成功');
                setTimeout(function() {
                    location.reload();
                }, 1000);
            } else {
                showToast(data.message || '删除失败', 'error');
            }
        })
        .catch(function(err) {
            console.error('删除失败:', err);
            showToast('删除失败，请重试', 'error');
        });
    }
    
    // 删除选中
    function deleteSelected() {
        const checkboxes = document.querySelectorAll('.item-checkbox:checked');
        if (checkboxes.length === 0) {
            showToast('请先选择要删除的商品', 'error');
            return;
        }
        
        if (!confirm('确定要删除选中的 ' + checkboxes.length + ' 件商品吗？')) return;
        
        const ids = Array.from(checkboxes).map(function(cb) {
            return cb.closest('tr').dataset.cartId;
        });
        
        fetch(contextPath + '/cart/deleteBatch', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ ids: ids })
        })
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (data.success) {
                showToast('删除成功');
                setTimeout(function() {
                    location.reload();
                }, 1000);
            } else {
                showToast(data.message || '删除失败', 'error');
            }
        })
        .catch(function(err) {
            console.error('删除失败', err);
            showToast('删除失败，请重试', 'error');
        });
    }
    
    // 去结算
    function checkout() {
        const checkboxes = document.querySelectorAll('.item-checkbox:checked');
        if (checkboxes.length === 0) {
            showToast('请先选择要结算的商品', 'error');
            return;
        }
        
        const cartIds = Array.from(checkboxes).map(function(cb) {
            return cb.closest('tr').dataset.cartId;
        });
        
        location.href = contextPath + '/order/toCreate?cartIds=' + cartIds.join(',');
    }
    
    // Toast提示
    function showToast(message, type) {
        type = type || 'success';
        const toast = document.createElement('div');
        toast.style.cssText = 
            'position: fixed;' +
            'top: 80px;' +
            'left: 50%;' +
            'transform: translateX(-50%);' +
            'background: ' + (type === 'success' ? '#27ba9b' : '#ff4d4f') + ';' +
            'color: #fff;' +
            'padding: 12px 24px;' +
            'border-radius: 8px;' +
            'font-size: 14px;' +
            'font-weight: 600;' +
            'z-index: 10000;' +
            'box-shadow: 0 4px 16px rgba(0,0,0,0.15);' +
            'animation: slideDown 0.3s ease-out;';
        toast.textContent = message;
        document.body.appendChild(toast);
        
        setTimeout(function() {
            toast.style.animation = 'slideUp 0.3s ease-out';
            setTimeout(function() { toast.remove(); }, 300);
        }, 2000);
    }
    
    // 添加动画样式
    const style = document.createElement('style');
    style.textContent = 
        '@keyframes slideDown {' +
        '    from { opacity: 0; transform: translateX(-50%) translateY(-20px); }' +
        '    to { opacity: 1; transform: translateX(-50%) translateY(0); }' +
        '}' +
        '@keyframes slideUp {' +
        '    from { opacity: 1; transform: translateX(-50%) translateY(0); }' +
        '    to { opacity: 0; transform: translateX(-50%) translateY(-20px); }' +
        '}';
    document.head.appendChild(style);
    
    // 页面加载时初始化
    document.addEventListener('DOMContentLoaded', function() {
        updateTotal();
    });
</script>

</body>
</html>
