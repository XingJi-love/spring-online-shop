<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="首页" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .main-layout {
        max-width: 1440px;
        margin: 0 auto;
        padding: 24px;
        display: grid;
        grid-template-columns: 200px 1fr;
        gap: 24px;
    }
    
    /* 侧边栏 */
    .sidebar {
        display: flex;
        flex-direction: column;
        gap: 16px;
    }
    
    .category-card {
        background: #fff;
        border: 1px solid #f0f4f3;
        border-radius: 16px;
        padding: 16px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    }
    
    .category-title {
        font-size: 12px;
        font-weight: 700;
        color: #65867e;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-bottom: 16px;
        padding: 0 8px;
    }
    
    .category-list {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }
    
    .category-item {
        display: flex;
        align-items: center;
        gap: 16px;
        padding: 12px 16px;
        border-radius: 12px;
        color: #333;
        text-decoration: none;
        transition: all 0.2s;
        font-size: 15px;
    }
    
    .category-item:hover {
        background: #f0f4f3;
    }
    
    .category-item.active {
        background: #d4f4e8;
        color: #22c39b;
        font-weight: 500;
    }
    
    .category-icon {
        width: 48px;
        height: 48px;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    
    .category-icon img {
        width: 32px;
        height: 32px;
    }
    
    .promo-card {
        background: linear-gradient(135deg, #22c39b 0%, #1ea886 100%);
        border-radius: 16px;
        padding: 20px;
        color: #fff;
        box-shadow: 0 8px 24px rgba(34, 195, 155, 0.25);
    }
    
    .promo-label {
        font-size: 12px;
        opacity: 0.9;
        margin-bottom: 4px;
    }
    
    .promo-amount {
        font-size: 32px;
        font-weight: 900;
        margin-bottom: 16px;
    }
    
    .promo-btn {
        width: 100%;
        background: #fff;
        color: #22c39b;
        border: none;
        padding: 10px;
        border-radius: 12px;
        font-weight: 700;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.2s;
    }
    
    .promo-btn:hover {
        background: #f6f8f7;
        transform: translateY(-2px);
    }
    
    /* 主内容区 */
    .main-content {
        display: flex;
        flex-direction: column;
        gap: 40px;
    }
    
    /* 轮播图 */
    .carousel-container {
        position: relative;
        width: 100%;
        height: 500px;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 12px 40px rgba(0,0,0,0.08);
    }
    
    .carousel-slides {
        position: relative;
        width: 100%;
        height: 100%;
    }
    
    .carousel-slide {
        position: absolute;
        width: 100%;
        height: 100%;
        opacity: 0;
        transition: opacity 0.6s ease-in-out;
    }
    
    .carousel-slide.active {
        opacity: 1;
    }
    
    .carousel-slide img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }
    
    .carousel-nav {
        position: absolute;
        bottom: 24px;
        left: 50%;
        transform: translateX(-50%);
        display: flex;
        gap: 12px;
        z-index: 10;
    }
    
    .carousel-dot {
        width: 10px;
        height: 10px;
        border-radius: 50%;
        background: rgba(255,255,255,0.5);
        cursor: pointer;
        transition: all 0.3s;
        border: 2px solid transparent;
    }
    
    .carousel-dot.active {
        background: #fff;
        width: 32px;
        border-radius: 5px;
    }
    
    .carousel-arrow {
        position: absolute;
        top: 50%;
        transform: translateY(-50%);
        width: 48px;
        height: 48px;
        background: rgba(255,255,255,0.9);
        border: none;
        border-radius: 50%;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
        z-index: 10;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    
    .carousel-arrow:hover {
        background: #fff;
        transform: translateY(-50%) scale(1.1);
    }
    
    .carousel-arrow.prev {
        left: 24px;
    }
    
    .carousel-arrow.next {
        right: 24px;
    }
    
    .carousel-arrow svg {
        width: 24px;
        height: 24px;
        fill: #333;
    }
    
    /* 商品区域 */
    .section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 24px;
    }
    
    .section-title {
        font-size: 24px;
        font-weight: 700;
        color: #121716;
        display: flex;
        align-items: center;
        gap: 12px;
    }
    
    .section-title::before {
        content: '';
        width: 4px;
        height: 24px;
        background: linear-gradient(180deg, #22c39b 0%, #1ea886 100%);
        border-radius: 2px;
    }
    
    .view-all {
        color: #22c39b;
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 4px;
        transition: all 0.2s;
    }
    
    .view-all:hover {
        gap: 8px;
    }
    
    .view-all svg {
        width: 16px;
        height: 16px;
        fill: currentColor;
    }
    
    .product-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
        gap: 20px;
    }
    
    .product-card {
        background: #fff;
        border: 1px solid #f0f4f3;
        border-radius: 16px;
        overflow: hidden;
        transition: all 0.3s;
        cursor: pointer;
        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    }
    
    .product-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 12px 32px rgba(0,0,0,0.1);
        border-color: #22c39b;
    }
    
    .product-image {
        position: relative;
        width: 100%;
        padding-top: 100%;
        background: #f8fcfb;
        overflow: hidden;
    }
    
    .product-image img {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.3s;
    }
    
    .product-card:hover .product-image img {
        transform: scale(1.05);
    }
    
    .product-badge {
        position: absolute;
        top: 12px;
        left: 12px;
        background: #22c39b;
        color: #fff;
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 700;
    }
    
    .product-info {
        padding: 16px;
    }
    
    .product-name {
        font-size: 15px;
        font-weight: 600;
        color: #121716;
        margin-bottom: 8px;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        line-height: 1.4;
        min-height: 42px;
    }
    
    .product-desc {
        font-size: 13px;
        color: #65867e;
        margin-bottom: 12px;
        display: -webkit-box;
        -webkit-line-clamp: 1;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .product-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .product-price {
        display: flex;
        align-items: baseline;
        gap: 4px;
    }
    
    .price-current {
        font-size: 24px;
        font-weight: 900;
        color: #22c39b;
    }
    
    .price-original {
        font-size: 14px;
        color: #a0b0ad;
        text-decoration: line-through;
    }
    
    .add-cart-btn {
        width: 36px;
        height: 36px;
        background: rgba(34, 195, 155, 0.1);
        border: none;
        border-radius: 50%;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
        color: #22c39b;
    }
    
    .add-cart-btn:hover {
        background: #22c39b;
        color: #fff;
        transform: scale(1.1);
    }
    
    .add-cart-btn svg {
        width: 20px;
        height: 20px;
        fill: currentColor;
    }
    
    /* 底部固定按钮 */
    .fixed-actions {
        position: fixed;
        bottom: 32px;
        right: 32px;
        display: flex;
        flex-direction: column;
        gap: 12px;
        z-index: 100;
    }
    
    .action-btn {
        width: 56px;
        height: 56px;
        background: #fff;
        border: 1px solid #e5e5e5;
        border-radius: 50%;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
        box-shadow: 0 4px 16px rgba(0,0,0,0.1);
        color: #666;
    }
    
    .action-btn:hover {
        background: #22c39b;
        color: #fff;
        border-color: #22c39b;
        transform: scale(1.1);
    }
    
    .action-btn svg {
        width: 24px;
        height: 24px;
        fill: currentColor;
    }
    
    /* 空状态 */
    .empty-state {
        text-align: center;
        padding: 80px 20px;
        color: #65867e;
    }
    
    .empty-state svg {
        width: 120px;
        height: 120px;
        fill: #dce5e3;
        margin-bottom: 24px;
    }
    
    .empty-state h3 {
        font-size: 18px;
        font-weight: 600;
        color: #121716;
        margin-bottom: 8px;
    }
    
    .empty-state p {
        font-size: 14px;
    }

</style>

<div class="main-layout">
    <!-- 侧边栏 -->
    <aside class="sidebar">
        <!-- 分类导航 -->
        <div class="category-card">
            <div class="category-title">商品分类</div>
            <div class="category-list">
                <a href="${pageContext.request.contextPath}/product/list" class="category-item active">
                    <div class="category-icon">
                        <img src="${pageContext.request.contextPath}/img/商品.svg" alt="全部商品">
                    </div>
                    全部商品
                </a>
                <c:forEach items="${categoryList}" var="category">
                    <a href="${pageContext.request.contextPath}/product/list?categoryId=${category.id}" class="category-item">
                        <div class="category-icon">
                            <c:choose>
                                <c:when test="${category.name == '服装鞋帽'}">
                                    <img src="${pageContext.request.contextPath}/img/服装.svg" alt="服装鞋帽">
                                </c:when>
                                <c:when test="${category.name == '美食零食'}">
                                    <img src="${pageContext.request.contextPath}/img/美食.svg" alt="美食零食">
                                </c:when>
                                <c:when test="${category.name == '家居用品'}">
                                    <img src="${pageContext.request.contextPath}/img/家具.svg" alt="家居用品">
                                </c:when>
                                <c:when test="${category.name == '厨房用品'}">
                                    <img src="${pageContext.request.contextPath}/img/厨房.svg" alt="厨房用品">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/img/热销.svg" alt="${category.name}">
                                </c:otherwise>
                            </c:choose>
                        </div>
                        ${category.name}
                    </a>
                </c:forEach>
            </div>
        </div>
        
        <!-- 优惠卡片 -->
        <div class="promo-card">
            <div class="promo-label">新人专享</div>
            <div class="promo-amount">¥50</div>
            <button class="promo-btn" onclick="location.href='${pageContext.request.contextPath}/user/toRegister'">立即领取</button>
        </div>
    </aside>
    
    <!-- 主内容 -->
    <main class="main-content">
        <!-- 轮播图 -->
        <div class="carousel-container">
            <div class="carousel-slides">
                <div class="carousel-slide active">
                    <img src="${pageContext.request.contextPath}/lb/lb2.jpg" alt="轮播图1">
                </div>
                <div class="carousel-slide">
                    <img src="${pageContext.request.contextPath}/lb/lb3.jpg" alt="轮播图2">
                </div>
                <div class="carousel-slide">
                    <img src="${pageContext.request.contextPath}/lb/lb4.jpg" alt="轮播图3">
                </div>
                <div class="carousel-slide">
                    <img src="${pageContext.request.contextPath}/lb/lb5.jpg" alt="轮播图4">
                </div>
            </div>
            
            <button class="carousel-arrow prev" onclick="changeSlide(-1)">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M15.41 7.41L14 6l-6 6 6 6 1.41-1.41L10.83 12z"/>
                </svg>
            </button>
            <button class="carousel-arrow next" onclick="changeSlide(1)">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
                </svg>
            </button>
            
            <div class="carousel-nav">
                <span class="carousel-dot active" onclick="goToSlide(0)"></span>
                <span class="carousel-dot" onclick="goToSlide(1)"></span>
                <span class="carousel-dot" onclick="goToSlide(2)"></span>
                <span class="carousel-dot" onclick="goToSlide(3)"></span>
            </div>
        </div>
        
        <!-- 热门商品 -->
        <section>
            <div class="section-header">
                <h2 class="section-title">热门商品</h2>
                <a href="${pageContext.request.contextPath}/product/list" class="view-all">
                    查看全部
                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
                    </svg>
                </a>
            </div>
            
            <c:choose>
                <c:when test="${not empty productList}">
                    <div class="product-grid">
                        <c:forEach items="${productList}" var="product" begin="0" end="11">
                            <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/detail?id=${product.id}'">
                                <div class="product-image">
                                    <img src="${pageContext.request.contextPath}${product.image}" alt="${product.name}">
                                    <c:if test="${product.status == 1}">
                                        <span class="product-badge">热卖</span>
                                    </c:if>
                                </div>
                                <div class="product-info">
                                    <h3 class="product-name">${product.name}</h3>
                                    <p class="product-desc">${product.description}</p>
                                    <div class="product-footer">
                                        <div class="product-price">
                                            <span class="price-current">¥<fmt:formatNumber value="${product.price}" pattern="#0.00"/></span>
                                        </div>
                                        <button class="add-cart-btn" onclick="event.stopPropagation(); addToCart(${product.id})">
                                            <img src="${pageContext.request.contextPath}/img/cat.svg" style="width: 20px; height: 20px;" alt="加入购物车">
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                        </svg>
                        <h3>暂无商品</h3>
                        <p>敬请期待更多精彩商品</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</div>

<!-- 底部固定按钮 -->
<div class="fixed-actions">
    <button class="action-btn" onclick="window.scrollTo({top: 0, behavior: 'smooth'})" title="回到顶部">
        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <path d="M7.41 15.41L12 10.83l4.59 4.58L18 14l-6-6-6 6z"/>
        </svg>
    </button>
    <button class="action-btn" onclick="location.href='${pageContext.request.contextPath}/cart/list'" title="购物车">
        <img src="${pageContext.request.contextPath}/img/cat.svg" style="width: 24px; height: 24px;" alt="购物车">
    </button>
</div>

<script>
    // 轮播图功能
    let currentSlide = 0;
    const slides = document.querySelectorAll('.carousel-slide');
    const dots = document.querySelectorAll('.carousel-dot');
    let autoPlayInterval;
    
    function showSlide(index) {
        slides.forEach(slide => slide.classList.remove('active'));
        dots.forEach(dot => dot.classList.remove('active'));
        
        if (index >= slides.length) currentSlide = 0;
        if (index < 0) currentSlide = slides.length - 1;
        
        slides[currentSlide].classList.add('active');
        dots[currentSlide].classList.add('active');
    }
    
    function changeSlide(direction) {
        currentSlide += direction;
        showSlide(currentSlide);
        resetAutoPlay();
    }
    
    function goToSlide(index) {
        currentSlide = index;
        showSlide(currentSlide);
        resetAutoPlay();
    }
    
    function autoPlay() {
        currentSlide++;
        showSlide(currentSlide);
    }
    
    function resetAutoPlay() {
        clearInterval(autoPlayInterval);
        autoPlayInterval = setInterval(autoPlay, 4000);
    }
    
    // 启动自动播放
    autoPlayInterval = setInterval(autoPlay, 4000);
    
    // 检查用户是否登录
    const isLoggedIn = <c:out value="${not empty sessionScope.user}" default="false"/>;
    const contextPath = '${pageContext.request.contextPath}';
    
    // 添加到购物车
    function addToCart(productId) {
        if (!isLoggedIn) {
            showToast('请先登录', 'error');
            setTimeout(function() {
                location.href = contextPath + '/user/toLogin';
            }, 1500);
            return;
        }
        
        fetch(contextPath + '/cart/add', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                productId: productId,
                quantity: 1
            })
        })
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (data.success) {
                showToast('已添加到购物车');
                updateCartCount();
            } else {
                showToast(data.message || '添加失败', 'error');
            }
        })
        .catch(function(err) {
            console.error('添加购物车失败', err);
            showToast('添加失败，请重试', 'error');
        });
    }
    
    // 更新购物车数量
    function updateCartCount() {
        fetch(contextPath + '/cart/count')
            .then(function(res) { return res.json(); })
            .then(function(data) {
                const cartCount = document.getElementById('cartCount');
                if (data.count > 0) {
                    cartCount.textContent = data.count;
                    cartCount.style.display = 'flex';
                } else {
                    cartCount.style.display = 'none';
                }
            })
            .catch(function(err) {
                console.error('获取购物车数量失败', err);
            });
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
            'background: ' + (type === 'success' ? '#22c39b' : '#ff4d4f') + ';' +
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
    
    // 页面加载时更新购物车数量
    if (isLoggedIn) {
        updateCartCount();
    }
</script>

<jsp:include page="common/footer.jsp"/>
