<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="商品列表" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .product-list-container {
        max-width: 1280px;
        margin: 0 auto;
        padding: 24px 40px;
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
    
    /* 筛选区域 */
    .filter-section {
        background: #fff;
        border-radius: 16px;
        border: 1px solid #f0f4f3;
        padding: 24px;
        margin-bottom: 32px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    }
    
    .filter-row {
        display: grid;
        grid-template-columns: 80px 1fr;
        gap: 16px;
        padding: 24px 0;
        border-bottom: 1px solid #f0f4f3;
    }
    
    .filter-row:first-child {
        padding-top: 0;
    }
    
    .filter-row:last-child {
        border-bottom: none;
        padding-bottom: 0;
    }
    
    .filter-label {
        color: #65867e;
        font-size: 13px;
        font-weight: 500;
        padding-top: 6px;
    }
    
    .filter-options {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
    }
    
    .filter-chip {
        padding: 6px 16px;
        border-radius: 8px;
        background: #f0f4f3;
        color: #121716;
        font-size: 13px;
        font-weight: 500;
        border: none;
        cursor: pointer;
        transition: all 0.2s;
    }
    
    .filter-chip:hover {
        background: rgba(39, 186, 155, 0.1);
    }
    
    .filter-chip.active {
        background: #27ba9b;
        color: #fff;
    }
    
    .filter-links {
        display: flex;
        flex-wrap: wrap;
        gap: 24px;
        row-gap: 8px;
    }
    
    .filter-link {
        color: #121716;
        font-size: 13px;
        transition: color 0.2s;
    }
    
    .filter-link:hover {
        color: #27ba9b;
    }
    
    /* 排序栏 */
    .sort-bar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: #fff;
        padding: 16px;
        border-radius: 16px;
        border: 1px solid #f0f4f3;
        margin-bottom: 24px;
    }
    
    .sort-options {
        display: flex;
        align-items: center;
        gap: 32px;
    }
    
    .sort-btn {
        display: flex;
        align-items: center;
        gap: 4px;
        background: none;
        border: none;
        color: #121716;
        font-size: 13px;
        font-weight: 500;
        cursor: pointer;
        transition: color 0.2s;
    }
    
    .sort-btn:hover {
        color: #27ba9b;
    }
    
    .sort-btn.active {
        color: #27ba9b;
        font-weight: 700;
    }
    
    .sort-arrows {
        display: flex;
        flex-direction: column;
        gap: -8px;
    }
    
    .sort-info {
        font-size: 13px;
        color: #65867e;
    }
    
    /* 商品网格 */
    .product-grid {
        display: grid;
        grid-template-columns: repeat(5, 1fr);
        gap: 24px;
        margin-bottom: 48px;
    }
    
    @media (max-width: 1200px) {
        .product-grid {
            grid-template-columns: repeat(4, 1fr);
        }
    }
    
    @media (max-width: 992px) {
        .product-grid {
            grid-template-columns: repeat(3, 1fr);
        }
    }
    
    @media (max-width: 768px) {
        .product-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }
    
    .product-card {
        position: relative;
        background: #fff;
        border-radius: 16px;
        border: 1px solid transparent;
        padding: 16px;
        cursor: pointer;
        transition: all 0.3s;
        overflow: hidden;
    }
    
    .product-card:hover {
        border-color: #27ba9b;
        box-shadow: 0 12px 40px rgba(0,0,0,0.1);
        transform: translateY(-4px);
    }
    
    .product-image-wrapper {
        position: relative;
        aspect-ratio: 1;
        overflow: hidden;
        border-radius: 12px;
        background: #f7f7f7;
        margin-bottom: 16px;
    }
    
    .product-image {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s;
    }
    
    .product-card:hover .product-image {
        transform: scale(1.1);
    }
    
    .cart-button {
        position: absolute;
        bottom: 0;
        left: 0;
        right: 0;
        padding: 12px;
        background: rgba(39, 186, 155, 0.9);
        color: #fff;
        text-align: center;
        font-weight: 700;
        font-size: 13px;
        transform: translateY(100%);
        opacity: 0;
        transition: all 0.3s;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
    }
    
    .cart-button img {
        width: 18px;
        height: 18px;
        filter: brightness(0) invert(1);
    }
    
    .product-card:hover .cart-button {
        transform: translateY(0);
        opacity: 1;
    }
    
    .product-name {
        color: #121716;
        font-size: 15px;
        font-weight: 600;
        margin-bottom: 4px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }
    
    .product-desc {
        color: #65867e;
        font-size: 12px;
        margin-bottom: 12px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }
    
    .product-price-row {
        display: flex;
        align-items: baseline;
        gap: 8px;
    }
    
    .product-price {
        color: #27ba9b;
        font-size: 20px;
        font-weight: 900;
    }
    
    .product-price-original {
        color: #65867e;
        font-size: 12px;
        text-decoration: line-through;
    }
    
    /* 分页 */
    .pagination {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        margin: 48px 0 80px;
    }
    
    .page-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        min-width: 40px;
        height: 40px;
        padding: 0 16px;
        border-radius: 8px;
        background: #fff;
        border: 1px solid #f0f4f3;
        color: #121716;
        font-size: 13px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.2s;
    }
    
    .page-btn:hover {
        border-color: #27ba9b;
        color: #27ba9b;
    }
    
    .page-btn.active {
        background: #27ba9b;
        color: #fff;
        border-color: #27ba9b;
        font-weight: 700;
        box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
    }
    
    .page-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
    }
    
    .page-ellipsis {
        color: #65867e;
        padding: 0 8px;
    }
    
    /* 空状态 */
    .empty-state {
        text-align: center;
        padding: 80px 20px;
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
        color: #65867e;
    }
    
    /* SVG图标 */
    .icon {
        width: 16px;
        height: 16px;
        fill: currentColor;
    }
</style>

<div class="product-list-container">
    <!-- 面包屑导航 -->
    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/">首页</a>
        <span class="breadcrumb-separator">/</span>
        <span class="breadcrumb-current">全部分类</span>
    </div>

    <!-- 筛选区域 -->
    <section class="filter-section">
        <!-- 分类筛选 -->
        <div class="filter-row">
            <div class="filter-label">分类:</div>
            <div class="filter-options">
                <button class="filter-chip ${empty param.categoryId ? 'active' : ''}" onclick="filterByCategory('')">全部</button>
                <c:forEach items="${categories}" var="category">
                    <button class="filter-chip ${param.categoryId == category.id ? 'active' : ''}" 
                            onclick="filterByCategory(${category.id})">${category.name}</button>
                </c:forEach>
            </div>
        </div>
        
        <!-- 价格筛选 -->
        <div class="filter-row">
            <div class="filter-label">价格:</div>
            <div class="filter-options">
                <button class="filter-chip ${empty param.minPrice ? 'active' : ''}" onclick="filterByPrice('', '')">全部</button>
                <button class="filter-chip ${param.minPrice == '0' && param.maxPrice == '50' ? 'active' : ''}" onclick="filterByPrice(0, 50)">0-50元</button>
                <button class="filter-chip ${param.minPrice == '50' && param.maxPrice == '100' ? 'active' : ''}" onclick="filterByPrice(50, 100)">50-100元</button>
                <button class="filter-chip ${param.minPrice == '100' && param.maxPrice == '200' ? 'active' : ''}" onclick="filterByPrice(100, 200)">100-200元</button>
                <button class="filter-chip ${param.minPrice == '200' ? 'active' : ''}" onclick="filterByPrice(200, 999999)">200元以上</button>
            </div>
        </div>
    </section>
    
    <!-- 排序栏 -->
    <div class="sort-bar">
        <div class="sort-options">
            <button class="sort-btn ${empty param.sort ? 'active' : ''}" onclick="sortBy('')">
                综合
                <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M7 10l5 5 5-5z"/>
                </svg>
            </button>
            <button class="sort-btn ${param.sort == 'new' ? 'active' : ''}" onclick="sortBy('new')">新品</button>
            <button class="sort-btn ${param.sort == 'sales' ? 'active' : ''}" onclick="sortBy('sales')">销量</button>
            <button class="sort-btn ${param.sort == 'price_asc' || param.sort == 'price_desc' ? 'active' : ''}" onclick="togglePriceSort()">
                价格
                <div class="sort-arrows">
                    <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" style="fill: ${param.sort == 'price_asc' ? '#27ba9b' : 'currentColor'}">
                        <path d="M7 14l5-5 5 5z"/>
                    </svg>
                    <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" style="fill: ${param.sort == 'price_desc' ? '#27ba9b' : 'currentColor'}">
                        <path d="M7 10l5 5 5-5z"/>
                    </svg>
                </div>
            </button>
        </div>
        <div class="sort-info">
            共 <c:out value="${pageBean.totalCount}" default="0"/> 件商品
        </div>
    </div>
    
    <!-- 商品网格 -->
    <c:choose>
        <c:when test="${not empty pageBean.list}">
            <div class="product-grid">
                <c:forEach items="${pageBean.list}" var="product">
                    <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product/detail?id=${product.id}'">
                        <div class="product-image-wrapper">
                            <img class="product-image" src="${pageContext.request.contextPath}${product.image}" alt="${product.name}">
                            <div class="cart-button" onclick="event.stopPropagation(); addToCart(${product.id})">
                                <img src="${pageContext.request.contextPath}/img/cat.svg" alt="">
                                加入购物车
                            </div>
                        </div>
                        <h3 class="product-name">${product.name}</h3>
                        <p class="product-desc">${product.description}</p>
                        <div class="product-price-row">
                            <span class="product-price">¥<fmt:formatNumber value="${product.price}" minFractionDigits="2" maxFractionDigits="2"/></span>
                        </div>
                    </div>
                </c:forEach>
            </div>
            
            <!-- 分页 -->
            <c:if test="${pageBean.totalPage > 1}">
                <div class="pagination">
                    <c:if test="${pageBean.currentPage > 1}">
                        <button class="page-btn" onclick="goToPage(${pageBean.currentPage - 1})">
                            <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M15.41 7.41L14 6l-6 6 6 6 1.41-1.41L10.83 12z"/>
                            </svg>
                            上一页
                        </button>
                    </c:if>
                    
                    <c:forEach begin="1" end="${pageBean.totalPage}" var="i">
                        <c:if test="${i == 1 || i == pageBean.totalPage || (i >= pageBean.currentPage - 1 && i <= pageBean.currentPage + 1)}">
                            <button class="page-btn ${i == pageBean.currentPage ? 'active' : ''}" 
                                    onclick="goToPage(${i})">${i}</button>
                        </c:if>
                        <c:if test="${i == 2 && pageBean.currentPage > 3}">
                            <span class="page-ellipsis">...</span>
                        </c:if>
                        <c:if test="${i == pageBean.totalPage - 1 && pageBean.currentPage < pageBean.totalPage - 2}">
                            <span class="page-ellipsis">...</span>
                        </c:if>
                    </c:forEach>
                    
                    <c:if test="${pageBean.currentPage < pageBean.totalPage}">
                        <button class="page-btn" onclick="goToPage(${pageBean.currentPage + 1})">
                            下一页
                            <svg class="icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
                            </svg>
                        </button>
                    </c:if>
                </div>
            </c:if>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M20 6h-2.18c.11-.31.18-.65.18-1 0-1.66-1.34-3-3-3-1.05 0-1.96.54-2.5 1.35l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
                </svg>
                <h3>暂无商品</h3>
                <p>换个条件试试吧</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    const contextPath = '${pageContext.request.contextPath}';
    const isLoggedIn = <c:out value="${not empty sessionScope.user}" default="false"/>;
    
    // 获取当前URL参数
    function getUrlParams() {
        const url = new URL(window.location.href);
        return {
            categoryId: url.searchParams.get('categoryId'),
            name: url.searchParams.get('name'),
            minPrice: url.searchParams.get('minPrice'),
            maxPrice: url.searchParams.get('maxPrice'),
            sort: url.searchParams.get('sort')
        };
    }
    
    // 构建URL
    function buildUrl(params) {
        const url = new URL(contextPath + '/product/list', window.location.origin);
        Object.keys(params).forEach(key => {
            if (params[key] !== null && params[key] !== undefined && params[key] !== '') {
                url.searchParams.set(key, params[key]);
            }
        });
        return url.toString();
    }
    
    // 分类筛选
    function filterByCategory(categoryId) {
        const params = getUrlParams();
        params.categoryId = categoryId || null;
        params.currentPage = 1;
        window.location.href = buildUrl(params);
    }
    
    // 价格筛选
    function filterByPrice(minPrice, maxPrice) {
        const params = getUrlParams();
        if (minPrice === '' || minPrice === null) {
            params.minPrice = null;
            params.maxPrice = null;
        } else {
            params.minPrice = minPrice;
            params.maxPrice = maxPrice;
        }
        params.currentPage = 1;
        window.location.href = buildUrl(params);
    }
    
    // 排序
    function sortBy(sortType) {
        const params = getUrlParams();
        params.sort = sortType || null;
        params.currentPage = 1;
        window.location.href = buildUrl(params);
    }
    
    // 价格排序切换
    function togglePriceSort() {
        const params = getUrlParams();
        const currentSort = params.sort;
        
        if (currentSort === 'price_asc') {
            params.sort = 'price_desc';
        } else {
            params.sort = 'price_asc';
        }
        params.currentPage = 1;
        window.location.href = buildUrl(params);
    }
    
    // 分页跳转
    function goToPage(page) {
        const params = getUrlParams();
        params.currentPage = page;
        window.location.href = buildUrl(params);
    }
    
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
                if (cartCount) {
                    if (data.count > 0) {
                        cartCount.textContent = data.count;
                        cartCount.style.display = 'flex';
                    } else {
                        cartCount.style.display = 'none';
                    }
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
</script>

</body>
</html>
