<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="${product.name}" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .breadcrumb {
        padding: 20px 0;
        font-size: 14px;
        color: #999;
    }
    
    .breadcrumb a {
        color: #666;
        transition: color 0.2s;
    }
    
    .breadcrumb a:hover {
        color: #27ba9b;
    }
    
    .breadcrumb span {
        margin: 0 8px;
    }
    
    .product-detail {
        background: #fff;
        border-radius: 12px;
        padding: 40px;
        display: grid;
        grid-template-columns: 500px 1fr;
        gap: 60px;
    }
    
    .product-gallery {
        position: sticky;
        top: 100px;
    }
    
    .main-image {
        width: 100%;
        height: 500px;
        object-fit: cover;
        border-radius: 12px;
        background: #f5f5f5;
        margin-bottom: 20px;
    }
    
    .thumbnail-list {
        display: flex;
        gap: 12px;
    }
    
    .thumbnail {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        cursor: pointer;
        border: 2px solid transparent;
        transition: all 0.2s;
    }
    
    .thumbnail:hover,
    .thumbnail.active {
        border-color: #27ba9b;
    }
    
    .product-main {
        padding-top: 20px;
    }
    
    .product-title {
        font-size: 28px;
        font-weight: 600;
        color: #333;
        margin-bottom: 16px;
        line-height: 1.4;
    }
    
    .product-subtitle {
        font-size: 16px;
        color: #999;
        margin-bottom: 30px;
    }
    
    .price-box {
        background: linear-gradient(135deg, #f0fdf9 0%, #fff 100%);
        border: 2px solid #d1f4e8;
        border-radius: 12px;
        padding: 24px;
        margin-bottom: 30px;
    }
    
    .price-label {
        font-size: 14px;
        color: #65867e;
        margin-bottom: 8px;
        font-weight: 600;
    }
    
    .current-price {
        font-size: 42px;
        font-weight: 700;
        color: #22c39b;
    }
    
    .current-price small {
        font-size: 24px;
    }
    
    .info-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
        margin-bottom: 30px;
    }
    
    .info-item {
        background: #f8fcfb;
        border: 1px solid #e5f2ef;
        border-radius: 12px;
        padding: 20px;
        transition: all 0.2s;
    }
    
    .info-item:hover {
        border-color: #22c39b;
        box-shadow: 0 4px 12px rgba(34, 195, 155, 0.1);
    }
    
    .info-label {
        font-size: 13px;
        color: #65867e;
        margin-bottom: 8px;
        font-weight: 600;
    }
    
    .info-value {
        font-size: 18px;
        color: #121716;
        font-weight: 600;
    }
    
    .info-value.highlight {
        color: #22c39b;
        font-weight: 700;
    }
    
    .status-badge {
        display: inline-flex;
        align-items: center;
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 14px;
        font-weight: 600;
    }
    
    .status-active {
        background: #d1f4e8;
        color: #22c39b;
    }
    
    .status-inactive {
        background: #fee;
        color: #c33;
    }
    
    .quantity-selector {
        display: flex;
        align-items: center;
        gap: 16px;
        margin-bottom: 30px;
    }
    
    .quantity-label {
        font-size: 16px;
        font-weight: 600;
        color: #333;
    }
    
    .quantity-control {
        display: flex;
        align-items: center;
        border: 1px solid #e5e5e5;
        border-radius: 8px;
        overflow: hidden;
    }
    
    .quantity-btn {
        width: 40px;
        height: 40px;
        border: none;
        background: #fff;
        color: #666;
        cursor: pointer;
        transition: all 0.2s;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .quantity-btn:hover:not(:disabled) {
        background: #f5f5f5;
        color: #27ba9b;
    }
    
    .quantity-btn:disabled {
        opacity: 0.3;
        cursor: not-allowed;
    }
    
    .quantity-input {
        width: 60px;
        height: 40px;
        border: none;
        border-left: 1px solid #e5e5e5;
        border-right: 1px solid #e5e5e5;
        text-align: center;
        font-size: 16px;
        font-weight: 500;
    }
    
    .action-buttons {
        display: flex;
        gap: 16px;
    }
    
    .btn-large {
        flex: 1;
        height: 52px;
        font-size: 16px;
        font-weight: 600;
        border-radius: 8px;
    }
    
    .product-tabs {
        margin-top: 60px;
    }
    
    .tab-nav {
        display: flex;
        gap: 40px;
        border-bottom: 2px solid #f5f5f5;
        margin-bottom: 30px;
    }
    
    .tab-btn {
        padding: 12px 0;
        border: none;
        background: none;
        font-size: 16px;
        font-weight: 500;
        color: #666;
        cursor: pointer;
        position: relative;
        transition: color 0.2s;
    }
    
    .tab-btn:hover,
    .tab-btn.active {
        color: #27ba9b;
    }
    
    .tab-btn.active::after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 0;
        right: 0;
        height: 2px;
        background: #27ba9b;
    }
    
    .tab-content {
        display: none;
    }
    
    .tab-content.active {
        display: block;
    }
    
    .detail-content {
        font-size: 15px;
        color: #666;
        line-height: 1.8;
    }
</style>

<div class="main-content">
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/">首页</a>
            <span>/</span>
            <a href="${pageContext.request.contextPath}/product/list">商品列表</a>
            <span>/</span>
            <span>${product.name}</span>
        </div>
        
        <div class="product-detail">
            <!-- 商品图片 -->
            <div class="product-gallery">
                <img src="${pageContext.request.contextPath}${product.image}" alt="${product.name}" class="main-image" id="mainImage" onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
            </div>
            
            <!-- 商品信息 -->
            <div class="product-main">
                <h1 class="product-title">${product.name}</h1>
                <p class="product-subtitle">新鲜直达 品质保证</p>
                
                <div class="price-box">
                    <div class="price-label">小兔鲜儿价</div>
                    <div class="current-price">
                        <small>¥</small><fmt:formatNumber value="${product.price}" pattern="0.00"/>
                    </div>
                </div>
                
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">商品分类</div>
                        <div class="info-value highlight">${product.categoryName != null ? product.categoryName : '热销商品'}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">库存数量</div>
                        <div class="info-value">${product.stock} 件</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">累计销量</div>
                        <div class="info-value">${product.sales != null ? product.sales : 0} 件</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">商品状态</div>
                        <div class="info-value status">
                            <c:choose>
                                <c:when test="${product.status == 1}">
                                    <span class="status-badge status-active">✓ 在售中</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-badge status-inactive">已下架</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
                
                <div class="quantity-selector">
                    <span class="quantity-label">数量</span>
                    <div class="quantity-control">
                        <button class="quantity-btn" onclick="decreaseQuantity()">
                            <svg class="icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M5 12H19" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                            </svg>
                        </button>
                        <input type="number" class="quantity-input" id="quantity" value="1" min="1" max="99" readonly>
                        <button class="quantity-btn" onclick="increaseQuantity()">
                            <svg class="icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M12 5V19M5 12H19" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                            </svg>
                        </button>
                    </div>
                </div>
                
                <div class="action-buttons">
                    <button class="btn btn-secondary btn-large" onclick="addToCart()">
                        <img src="${pageContext.request.contextPath}/img/cat.svg" class="icon" alt="购物车">
                        加入购物车
                    </button>
                    <button class="btn btn-primary btn-large" onclick="buyNow()">
                        立即购买
                    </button>
                </div>
                
                <div class="product-tabs">
                    <div class="tab-nav">
                        <button class="tab-btn active" onclick="switchTab(0)">商品详情</button>
                        <button class="tab-btn" onclick="switchTab(1)">规格参数</button>
                        <button class="tab-btn" onclick="switchTab(2)">售后保障</button>
                    </div>
                    
                    <div class="tab-content active">
                        <div class="detail-content">
                            <p>${product.description}</p>
                            <p style="margin-top: 16px;">这是一款优质的商品，精心挑选，品质保证。</p>
                        </div>
                    </div>
                    
                    <div class="tab-content">
                        <div class="detail-content">
                            <p>商品名称：${product.name}</p>
                            <p>商品价格：¥<fmt:formatNumber value="${product.price}" pattern="0.00"/></p>
                            <p>商品分类：${product.categoryName}</p>
                        </div>
                    </div>
                    
                    <div class="tab-content">
                        <div class="detail-content">
                            <p>• 7天无理由退换货</p>
                            <p>• 正品保证</p>
                            <p>• 全国联保</p>
                            <p>• 售后服务热线：400-888-8888</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function decreaseQuantity() {
        const input = document.getElementById('quantity');
        const value = parseInt(input.value);
        if (value > 1) {
            input.value = value - 1;
        }
    }
    
    function increaseQuantity() {
        const input = document.getElementById('quantity');
        const value = parseInt(input.value);
        if (value < 99) {
            input.value = value + 1;
        }
    }
    
    function switchTab(index) {
        const tabs = document.querySelectorAll('.tab-btn');
        const contents = document.querySelectorAll('.tab-content');
        
        tabs.forEach((tab, i) => {
            if (i === index) {
                tab.classList.add('active');
                contents[i].classList.add('active');
            } else {
                tab.classList.remove('active');
                contents[i].classList.remove('active');
            }
        });
    }
    
    function addToCart() {
        <c:choose>
            <c:when test="${empty sessionScope.user}">
                if (confirm('请先登录')) {
                    location.href = '${pageContext.request.contextPath}/user/toLogin';
                }
            </c:when>
            <c:otherwise>
                const quantity = parseInt(document.getElementById('quantity').value);
                
                fetch('${pageContext.request.contextPath}/cart/add', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify({
                        productId: ${product.id},
                        quantity: quantity
                    })
                })
                .then(res => res.json())
                .then(data => {
                    if (data.success) {
                        if (confirm('添加成功！是否前往购物车？')) {
                            location.href = '${pageContext.request.contextPath}/cart/list';
                        } else {
                            updateCartCount();
                        }
                    } else {
                        alert(data.message || '添加失败');
                    }
                })
                .catch(err => {
                    console.error('添加购物车失败', err);
                    alert('添加失败，请重试');
                });
            </c:otherwise>
        </c:choose>
    }
    
    function buyNow() {
        <c:choose>
            <c:when test="${empty sessionScope.user}">
                if (confirm('请先登录')) {
                    location.href = '${pageContext.request.contextPath}/user/toLogin';
                }
            </c:when>
            <c:otherwise>
                addToCart();
                setTimeout(() => {
                    location.href = '${pageContext.request.contextPath}/cart/list';
                }, 500);
            </c:otherwise>
        </c:choose>
    }
</script>

</body>
</html>
