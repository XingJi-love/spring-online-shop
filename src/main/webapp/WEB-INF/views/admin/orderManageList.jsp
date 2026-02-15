<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 - 小兔鲜儿商城后台</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-common.css">
</head>
<body>
    <div class="admin-layout">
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
                <li class="menu-item active">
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
                <h1 class="page-title">订单管理</h1>
            </div>
            
            <div class="data-table">
                <table>
                    <thead>
                        <tr>
                            <th>订单号</th>
                            <th>用户</th>
                            <th>收货人</th>
                            <th>联系电话</th>
                            <th>订单金额</th>
                            <th>状态</th>
                            <th>下单时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${pageBean.list}" var="order">
                            <tr>
                                <td>${order.orderNo}</td>
                                <td>${not empty order.userRealName ? order.userRealName : order.username}</td>
                                <td>${order.receiverName}</td>
                                <td>${order.receiverPhone}</td>
                                <td>¥<fmt:formatNumber value="${order.totalAmount}" pattern="0.00"/></td>
                                <td>
                                    <span class="status-badge status-${order.status}">
                                        <c:choose>
                                            <c:when test="${order.status == 0}">待支付</c:when>
                                            <c:when test="${order.status == 1}">待发货</c:when>
                                            <c:when test="${order.status == 2}">待收货</c:when>
                                            <c:when test="${order.status == 3}">已完成</c:when>
                                            <c:when test="${order.status == 4}">已取消</c:when>
                                        </c:choose>
                                    </span>
                                </td>
                                <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                <td>
                                    <div class="action-btns">
                                        <button class="btn btn-primary btn-sm" onclick="location.href='${pageContext.request.contextPath}/admin/order/detail/${order.id}'">查看</button>
                                        <c:if test="${order.status == 1}">
                                            <button class="btn btn-primary btn-sm" onclick="updateStatus(${order.id}, 2)">发货</button>
                                        </c:if>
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
            location.href = '${pageContext.request.contextPath}/admin/order/list?page=' + page;
        }
        
        function updateStatus(id, status) {
            if (!confirm('确定要发货吗？')) return;
            
            fetch('${pageContext.request.contextPath}/admin/order/updateStatus', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'id=' + id + '&status=' + status
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                if (data.success) {
                    location.reload();
                }
            })
            .catch(err => {
                console.error('操作失败', err);
                alert('操作失败，请重试');
            });
        }
    </script>
</body>
</html>
