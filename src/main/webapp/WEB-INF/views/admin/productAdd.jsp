<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加商品 - 小兔鲜儿商城后台</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-common.css">
    <style>
        /* 表单页特有样式 */
        .form-card { background: var(--bg-white); border-radius: var(--radius-lg); padding: 32px; max-width: 800px; box-shadow: var(--shadow-sm); margin: 0 auto; }
        .form-label .required { color: var(--danger-color); margin-left: 4px; }
        textarea.form-input { height: 100px; padding: 12px; resize: vertical; }
        .image-preview { width: 200px; height: 200px; border: 2px dashed var(--border-color); border-radius: var(--radius-lg); display: flex; align-items: center; justify-content: center; cursor: pointer; overflow: hidden; transition: var(--transition-normal); }
        .image-preview:hover { border-color: var(--primary-color); }
        .image-preview img { width: 100%; height: 100%; object-fit: cover; }
        .image-placeholder { text-align: center; color: var(--text-muted); }
        .image-placeholder svg { width: 48px; height: 48px; margin-bottom: 8px; }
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
                <li class="menu-item" onclick="location.href='${pageContext.request.contextPath}/admin/dashboard'">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M3 13H11V3H3V13ZM3 21H11V15H3V21ZM13 21H21V11H13V21ZM13 3V9H21V3H13Z" fill="currentColor"/>
                    </svg>
                    控制台
                </li>
                <li class="menu-item active" onclick="location.href='${pageContext.request.contextPath}/admin/product/list'">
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
        
        <main class="main-content">
            <div class="page-header">
                <h1 class="page-title">添加商品</h1>
            </div>
            
            <div class="form-card">
                <form id="productForm">
                    <div class="form-group">
                        <label class="form-label">商品名称<span class="required">*</span></label>
                        <input type="text" name="name" class="form-input" placeholder="请输入商品名称" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品分类<span class="required">*</span></label>
                        <select name="categoryId" class="form-input" required>
                            <option value="">请选择分类</option>
                            <c:forEach items="${categories}" var="category">
                                <option value="${category.id}">${category.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品价格<span class="required">*</span></label>
                        <input type="number" name="price" class="form-input" placeholder="请输入商品价格" step="0.01" min="0" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品库存<span class="required">*</span></label>
                        <input type="number" name="stock" class="form-input" placeholder="请输入商品库存" min="0" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品图片<span class="required">*</span></label>
                        <input type="text" name="image" class="form-input" placeholder="请输入图片路径，如：/product/goods1.png" required>
                        <div style="margin-top: 12px; font-size: 13px; color: #999;">
                            提示：图片应放在 webapp/product 目录下，路径格式：/product/文件名.png
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品描述</label>
                        <textarea name="description" class="form-input" placeholder="请输入商品描述"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">商品状态</label>
                        <select name="status" class="form-input">
                            <option value="1">上架</option>
                            <option value="0">下架</option>
                        </select>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-default" onclick="history.back()">取消</button>
                        <button type="submit" class="btn btn-primary">提交</button>
                    </div>
                </form>
            </div>
        </main>
    </div>
    
    <script>
        document.getElementById('productForm').onsubmit = function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const data = {
                name: formData.get('name'),
                categoryId: parseInt(formData.get('categoryId')),
                price: parseFloat(formData.get('price')),
                stock: parseInt(formData.get('stock')),
                image: formData.get('image'),
                description: formData.get('description'),
                status: parseInt(formData.get('status'))
            };
            
            fetch('${pageContext.request.contextPath}/admin/product/add', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data)
            })
            .then(res => res.json())
            .then(result => {
                alert(result.message);
                if (result.success) {
                    location.href = '${pageContext.request.contextPath}/admin/product/list';
                }
            })
            .catch(err => {
                console.error('添加失败', err);
                alert('添加失败，请重试');
            });
        };
    </script>
</body>
</html>
