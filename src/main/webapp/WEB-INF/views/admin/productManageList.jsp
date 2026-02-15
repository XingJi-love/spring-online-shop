<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品管理 - 小兔鲜儿商城后台</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-common.css">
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
                <li class="menu-item active">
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
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/order/list'">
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
        
        <!-- 主内容 -->
        <main class="main-content">
            <div class="page-header">
                <h1 class="page-title">商品管理</h1>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/admin/product/toAdd'">
                    + 添加商品
                </button>
            </div>
            
            <div class="toolbar">
                <form action="${pageContext.request.contextPath}/admin/product/list" method="get" style="display: flex; gap: 16px; flex: 1;">
                    <input type="text" name="name" class="search-input" placeholder="搜索商品名称" value="${param.name}">
                    <select name="categoryId" class="search-input" style="max-width: 150px;">
                        <option value="">全部分类</option>
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.id}" ${param.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                    <button type="submit" class="btn btn-primary">
                        <img src="${pageContext.request.contextPath}/img/search.svg" style="width: 18px; height: 18px; vertical-align: middle;" alt="搜索">
                    </button>
                </form>
            </div>
            
            <div class="data-table">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>商品图片</th>
                            <th>商品名称</th>
                            <th>分类</th>
                            <th>价格</th>
                            <th>库存</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${pageBean.list}" var="product">
                            <tr>
                                <td>${product.id}</td>
                                <td>
                                    <img src="${pageContext.request.contextPath}${product.image}" class="product-img" onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                                </td>
                                <td>${product.name}</td>
                                <td>${product.categoryName}</td>
                                <td>¥<fmt:formatNumber value="${product.price}" pattern="0.00"/></td>
                                <td>${product.stock}</td>
                                <td>
                                    <span class="status-badge ${product.status == 1 ? 'status-active' : 'status-inactive'}">
                                        ${product.status == 1 ? '上架' : '下架'}
                                    </span>
                                </td>
                                <td>
                                    <div class="action-btns">
                                        <button class="btn btn-primary btn-sm" onclick="location.href='${pageContext.request.contextPath}/admin/product/toEdit/${product.id}'">编辑</button>
                                        <button class="btn btn-primary btn-sm" onclick="toggleStatus(${product.id}, ${product.status == 1 ? 0 : 1})">
                                            ${product.status == 1 ? '下架' : '上架'}
                                        </button>
                                        <button class="btn btn-danger btn-sm" onclick="deleteProduct(${product.id})">删除</button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <c:if test="${pageBean.totalPage > 1}">
                    <div class="pagination">
                        <button class="page-btn" onclick="goPage(${pageBean.currentPage - 1})" ${pageBean.currentPage == 1 ? 'disabled' : ''}>上一页</button>
                        <c:forEach begin="1" end="${pageBean.totalPage}" var="i">
                            <c:if test="${i >= pageBean.currentPage - 2 && i <= pageBean.currentPage + 2}">
                                <button class="page-btn ${i == pageBean.currentPage ? 'active' : ''}" onclick="goPage(${i})">${i}</button>
                            </c:if>
                        </c:forEach>
                        <button class="page-btn" onclick="goPage(${pageBean.currentPage + 1})" ${pageBean.currentPage == pageBean.totalPage ? 'disabled' : ''}>下一页</button>
                    </div>
                </c:if>
            </div>
        </main>
    </div>
    
    <script>
        function goPage(page) {
            const url = new URL(window.location.href);
            url.searchParams.set('page', page);
            window.location.href = url.toString();
        }
        
        function toggleStatus(id, status) {
            fetch('${pageContext.request.contextPath}/admin/product/updateStatus', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: new URLSearchParams({
                    id: id,
                    status: status
                })
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                if (data.success) {
                    location.reload();
                }
            })
            .catch(err => {
                console.error('更新状态失败', err);
                alert('操作失败，请重试');
            });
        }
        
        function deleteProduct(id) {
            if (!confirm('确定要删除这个商品吗？')) return;
            
            fetch('${pageContext.request.contextPath}/admin/product/delete/' + id, {
                method: 'DELETE'
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                if (data.success) {
                    location.reload();
                }
            })
            .catch(err => {
                console.error('删除失败', err);
                alert('删除失败，请重试');
            });
        }
    </script>
</body>
</html>
