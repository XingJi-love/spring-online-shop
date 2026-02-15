<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>控制台 - 小兔鲜儿商城后台</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-common.css">
    <style>
        /* Dashboard 页面特有样式 */
        .data-table-card {
            background: var(--bg-white);
            border-radius: var(--radius-lg);
            overflow: hidden;
            box-shadow: var(--shadow-sm);
        }
        
        .action-btn {
            background: var(--bg-white);
            padding: 24px;
            border-radius: var(--radius-lg);
            border: 1px solid transparent;
            cursor: pointer;
            transition: var(--transition-normal);
            text-align: center;
            box-shadow: var(--shadow-sm);
        }
        
        .action-btn:hover {
            border-color: var(--primary-color);
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        
        .action-btn-icon {
            font-size: 36px;
            margin-bottom: 12px;
        }
        
        .action-btn-text {
            font-size: 14px;
            font-weight: 500;
            color: var(--text-primary);
        }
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
                <li class="menu-item active">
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
            <!-- 页面标题 -->
            <div class="page-header">
                <h1 class="page-title">控制台</h1>
                <p class="page-subtitle">欢迎回来，这是您的数据概览</p>
            </div>
            
            <!-- 统计卡片 -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon blue">
                        <svg width="32" height="32" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 2L2 7L12 12L22 7L12 2Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            <path d="M2 17L12 22L22 17" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            <path d="M2 12L12 17L22 12" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-label">总订单数</div>
                        <div class="stat-value">${totalOrders}</div>
                        <div class="stat-trend ${orderGrowthPositive ? 'trend-up' : 'trend-down'}">
                            ${orderGrowthPositive ? '↑' : '↓'} 较昨日 ${orderGrowthPositive ? '+' : '-'}${orderGrowth}%
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon green">
                        <svg width="32" height="32" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 2V22M17 5H9.5C8.57174 5 7.6815 5.36875 7.02513 6.02513C6.36875 6.6815 6 7.57174 6 8.5C6 9.42826 6.36875 10.3185 7.02513 10.9749C7.6815 11.6313 8.57174 12 9.5 12H14.5C15.4283 12 16.3185 12.3687 16.9749 13.0251C17.6313 13.6815 18 14.5717 18 15.5C18 16.4283 17.6313 17.3185 16.9749 17.9749C16.3185 18.6313 15.4283 19 14.5 19H6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-label">总销售额</div>
                        <div class="stat-value">¥<fmt:formatNumber value="${totalRevenue}" pattern="#,##0.00"/></div>
                        <div class="stat-trend ${salesGrowthPositive ? 'trend-up' : 'trend-down'}">
                            ${salesGrowthPositive ? '↑' : '↓'} 较昨日 ${salesGrowthPositive ? '+' : '-'}${salesGrowth}%
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon orange">
                        <svg width="32" height="32" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="3" y="3" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                            <rect x="14" y="3" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                            <rect x="3" y="14" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                            <rect x="14" y="14" width="7" height="7" rx="1" stroke="currentColor" stroke-width="2"/>
                        </svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-label">商品总数</div>
                        <div class="stat-value">${totalProducts}</div>
                        <div class="stat-trend ${productGrowthPositive ? 'trend-up' : 'trend-down'}">
                            ${productGrowthPositive ? '↑' : '↓'} 较上周 ${productGrowthPositive ? '+' : '-'}${productGrowth}%
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon purple">
                        <svg width="32" height="32" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M17 21V19C17 17.9391 16.5786 16.9217 15.8284 16.1716C15.0783 15.4214 14.0609 15 13 15H5C3.93913 15 2.92172 15.4214 2.17157 16.1716C1.42143 16.9217 1 17.9391 1 19V21" stroke="currentColor" stroke-width="2"/>
                            <circle cx="9" cy="7" r="4" stroke="currentColor" stroke-width="2"/>
                            <path d="M23 21V19C22.9993 18.1137 22.7044 17.2528 22.1614 16.5523C21.6184 15.8519 20.8581 15.3516 20 15.13" stroke="currentColor" stroke-width="2"/>
                            <path d="M16 3.13C16.8604 3.35031 17.623 3.85071 18.1676 4.55232C18.7122 5.25392 19.0078 6.11683 19.0078 7.005C19.0078 7.89318 18.7122 8.75608 18.1676 9.45769C17.623 10.1593 16.8604 10.6597 16 10.88" stroke="currentColor" stroke-width="2"/>
                        </svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-label">用户总数</div>
                        <div class="stat-value">${totalUsers}</div>
                        <div class="stat-trend ${userGrowthPositive ? 'trend-up' : 'trend-down'}">
                            ${userGrowthPositive ? '↑' : '↓'} 较上周 ${userGrowthPositive ? '+' : '-'}${userGrowth}%
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- 快捷操作 -->
            <div class="quick-actions">
                <div class="action-btn" onclick="location.href='${pageContext.request.contextPath}/admin/product/list'">
                    <div class="action-btn-icon">📦</div>
                    <div class="action-btn-text">商品管理</div>
                </div>
                <div class="action-btn" onclick="location.href='${pageContext.request.contextPath}/admin/order/list'">
                    <div class="action-btn-icon">📋</div>
                    <div class="action-btn-text">订单管理</div>
                </div>
                <div class="action-btn" onclick="location.href='${pageContext.request.contextPath}/admin/user/list'">
                    <div class="action-btn-icon">👥</div>
                    <div class="action-btn-text">用户管理</div>
                </div>
                <div class="action-btn" onclick="location.href='${pageContext.request.contextPath}/admin/category/list'">
                    <div class="action-btn-icon">🏷️</div>
                    <div class="action-btn-text">分类管理</div>
                </div>
            </div>
            
            <!-- 图表区域 -->
            <div class="charts-row">
                <div class="chart-card">
                    <div class="chart-header">
                        <div class="chart-title">销售趋势</div>
                        <div class="chart-filter">
                            <button class="filter-btn active" data-period="week">本周</button>
                            <button class="filter-btn" data-period="month">本月</button>
                        </div>
                    </div>
                    <div id="salesChart" style="height: 300px;"></div>
                </div>
                
                <div class="chart-card">
                    <div class="chart-header">
                        <div class="chart-title">分类占比</div>
                    </div>
                    <div id="categoryChart" style="height: 300px;"></div>
                </div>
            </div>
            
            <!-- 热销商品 -->
            <div class="data-table-card">
                <div class="table-header">
                    <h3 class="table-title">热销商品 TOP 10</h3>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>排名</th>
                            <th>商品信息</th>
                            <th>分类</th>
                            <th>价格</th>
                            <th>销量</th>
                            <th>库存状态</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${topProducts}" var="product" varStatus="status">
                            <tr>
                                <td>
                                    <c:choose>
                                        <c:when test="${status.index == 0}">🥇</c:when>
                                        <c:when test="${status.index == 1}">🥈</c:when>
                                        <c:when test="${status.index == 2}">🥉</c:when>
                                        <c:otherwise>${status.index + 1}</c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="product-info">
                                        <img src="${pageContext.request.contextPath}${product.image}" 
                                             class="product-img" 
                                             onerror="this.src='${pageContext.request.contextPath}/product/goods1.png'">
                                        <span>${product.name}</span>
                                    </div>
                                </td>
                                <td>${product.categoryName}</td>
                                <td>¥<fmt:formatNumber value="${product.price}" pattern="0.00"/></td>
                                <td>${product.salesCount}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${product.stock > 50}">
                                            <span class="status-badge status-success">充足</span>
                                        </c:when>
                                        <c:when test="${product.stock > 10}">
                                            <span class="status-badge status-warning">偏低</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-danger">紧缺</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty topProducts}">
                            <tr>
                                <td colspan="6" style="text-align: center; color: #8c8c8c; padding: 40px;">
                                    暂无数据
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
            
            <div style="height: 24px;"></div>
            
            <!-- 最近订单 -->
            <div class="data-table-card">
                <div class="table-header">
                    <h3 class="table-title">最近订单</h3>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>订单号</th>
                            <th>用户</th>
                            <th>商品数量</th>
                            <th>订单金额</th>
                            <th>状态</th>
                            <th>下单时间</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${recentOrders}" var="order">
                            <tr>
                                <td>${order.orderNo}</td>
                                <td>${not empty order.userName ? order.userName : order.username}</td>
                                <td>${order.itemCount} 件</td>
                                <td>¥<fmt:formatNumber value="${order.totalAmount}" pattern="0.00"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 0}">
                                            <span class="status-badge status-warning">待支付</span>
                                        </c:when>
                                        <c:when test="${order.status == 1}">
                                            <span class="status-badge" style="background: #e6f7ff; color: #1890ff;">待发货</span>
                                        </c:when>
                                        <c:when test="${order.status == 2}">
                                            <span class="status-badge" style="background: #f0f5ff; color: #597ef7;">待收货</span>
                                        </c:when>
                                        <c:when test="${order.status == 3}">
                                            <span class="status-badge status-success">已完成</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-danger">已取消</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty recentOrders}">
                            <tr>
                                <td colspan="6" style="text-align: center; color: #8c8c8c; padding: 40px;">
                                    暂无订单数据
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
    
    <!-- 引入 ECharts -->
    <script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
    
    <script>
        // 销售趋势数据（从后端传递）
        const weeklySalesData = [
            <c:forEach items="${weeklySales}" var="item" varStatus="status">
                {
                    date: '${item.date}',
                    sales: ${item.sales}
                }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ];
        
        // 分类占比数据（从后端传递）
        const categoryData = [
            <c:forEach items="${categoryDistribution}" var="item" varStatus="status">
                {
                    name: '${item.categoryName}',
                    value: ${item.productCount},
                    percentage: ${item.percentage}
                }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ];
        
        // 初始化销售趋势图表
        const salesChart = echarts.init(document.getElementById('salesChart'));
        const salesOption = {
            tooltip: {
                trigger: 'axis',
                formatter: function(params) {
                    return params[0].name + '<br/>' +
                           params[0].marker + '销售额: ¥' + params[0].value.toFixed(2);
                }
            },
            grid: {
                left: '3%',
                right: '4%',
                bottom: '3%',
                top: '10%',
                containLabel: true
            },
            xAxis: {
                type: 'category',
                boundaryGap: false,
                data: weeklySalesData.map(item => {
                    const date = new Date(item.date);
                    return (date.getMonth() + 1) + '/' + date.getDate();
                }),
                axisLine: {
                    lineStyle: {
                        color: '#e8e8e8'
                    }
                },
                axisLabel: {
                    color: '#8c8c8c'
                }
            },
            yAxis: {
                type: 'value',
                axisLine: {
                    show: false
                },
                axisTick: {
                    show: false
                },
                axisLabel: {
                    color: '#8c8c8c',
                    formatter: '¥{value}'
                },
                splitLine: {
                    lineStyle: {
                        color: '#f0f0f0'
                    }
                }
            },
            series: [{
                name: '销售额',
                type: 'line',
                smooth: true,
                symbol: 'circle',
                symbolSize: 8,
                data: weeklySalesData.map(item => item.sales),
                lineStyle: {
                    color: '#1890ff',
                    width: 3
                },
                itemStyle: {
                    color: '#1890ff'
                },
                areaStyle: {
                    color: {
                        type: 'linear',
                        x: 0,
                        y: 0,
                        x2: 0,
                        y2: 1,
                        colorStops: [{
                            offset: 0,
                            color: 'rgba(24, 144, 255, 0.3)'
                        }, {
                            offset: 1,
                            color: 'rgba(24, 144, 255, 0)'
                        }]
                    }
                }
            }]
        };
        salesChart.setOption(salesOption);
        
        // 初始化分类占比图表
        const categoryChart = echarts.init(document.getElementById('categoryChart'));
        const colors = ['#1890ff', '#52c41a', '#faad14', '#722ed1', '#eb2f96', '#13c2c2'];
        const categoryOption = {
            tooltip: {
                trigger: 'item',
                formatter: function(params) {
                    return params.name + '<br/>' +
                           params.marker + '商品数: ' + params.value + '<br/>' +
                           '占比: ' + params.percent.toFixed(1) + '%';
                }
            },
            legend: {
                orient: 'horizontal',
                bottom: '5%',
                left: 'center',
                textStyle: {
                    color: '#595959'
                },
                data: categoryData.map(item => item.name)
            },
            series: [{
                name: '分类占比',
                type: 'pie',
                radius: ['40%', '70%'],
                center: ['50%', '45%'],
                avoidLabelOverlap: true,
                itemStyle: {
                    borderRadius: 8,
                    borderColor: '#fff',
                    borderWidth: 2
                },
                label: {
                    show: true,
                    formatter: '{d}%',
                    color: '#fff',
                    fontSize: 14,
                    fontWeight: 'bold'
                },
                emphasis: {
                    label: {
                        show: true,
                        fontSize: 16,
                        fontWeight: 'bold'
                    },
                    itemStyle: {
                        shadowBlur: 10,
                        shadowOffsetX: 0,
                        shadowColor: 'rgba(0, 0, 0, 0.5)'
                    }
                },
                data: categoryData.map((item, index) => ({
                    name: item.name,
                    value: item.value,
                    itemStyle: {
                        color: colors[index % colors.length]
                    }
                }))
            }]
        };
        categoryChart.setOption(categoryOption);
        
        // 响应式调整
        window.addEventListener('resize', function() {
            salesChart.resize();
            categoryChart.resize();
        });
        
        // 图表筛选按钮交互（预留功能）
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const period = this.getAttribute('data-period');
                
                // 更新按钮状态
                this.parentElement.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                
                // 加载新数据
                fetch('${pageContext.request.contextPath}/admin/dashboard/sales?period=' + period)
                    .then(response => response.json())
                    .then(data => {
                        if (data.success) {
                            const newData = data.data;
                            
                            // 更新图表数据
                            salesOption.xAxis.data = newData.map(item => {
                                const date = new Date(item.date);
                                return (date.getMonth() + 1) + '/' + date.getDate();
                            });
                            salesOption.series[0].data = newData.map(item => item.sales);
                            
                            // 重新渲染图表
                            salesChart.setOption(salesOption);
                        }
                    })
                    .catch(err => {
                        console.error('加载数据失败:', err);
                    });
            });
        });
        
        // 自动刷新数据（可选）
        // setInterval(() => {
        //     location.reload();
        // }, 60000); // 每分钟刷新一次
    </script>
</body>
</html>
