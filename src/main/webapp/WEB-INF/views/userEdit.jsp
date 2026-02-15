<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="编辑资料" scope="request"/>
<jsp:include page="common/header.jsp"/>

<style>
    .edit-container {
        max-width: 600px;
        margin: 0 auto;
    }
    
    .edit-card {
        background: #fff;
        border-radius: 12px;
        padding: 40px;
    }
    
    .card-header {
        margin-bottom: 30px;
        padding-bottom: 20px;
        border-bottom: 2px solid #f5f5f5;
    }
    
    .card-title {
        font-size: 24px;
        font-weight: 600;
        color: #333;
    }
    
    .form-group {
        margin-bottom: 24px;
    }
    
    .form-label {
        display: block;
        font-size: 14px;
        font-weight: 500;
        color: #666;
        margin-bottom: 8px;
    }
    
    .form-input {
        width: 100%;
        height: 48px;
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
    
    .form-input:disabled {
        background: #f5f5f5;
        cursor: not-allowed;
    }
    
    /* 头像上传 */
    .avatar-upload {
        display: flex;
        align-items: center;
        gap: 20px;
    }
    
    .avatar-preview {
        width: 96px;
        height: 96px;
        border-radius: 50%;
        object-fit: cover;
        border: 3px solid #f0f0f0;
    }
    
    .avatar-actions {
        flex: 1;
    }
    
    .upload-btn {
        display: inline-block;
        padding: 10px 20px;
        background: #27ba9b;
        color: #fff;
        border-radius: 8px;
        cursor: pointer;
        font-size: 14px;
        transition: all 0.2s;
    }
    
    .upload-btn:hover {
        background: #1fa883;
    }
    
    .upload-hint {
        font-size: 12px;
        color: #999;
        margin-top: 8px;
    }
    
    #avatarInput {
        display: none;
    }
    
    .form-actions {
        display: flex;
        gap: 16px;
        margin-top: 30px;
    }
    
    .btn-large {
        flex: 1;
        height: 48px;
        font-size: 16px;
    }
</style>

<div class="main-content">
    <div class="container">
        <div class="edit-container">
            <div class="edit-card">
                <div class="card-header">
                    <h2 class="card-title">编辑资料</h2>
                </div>
                
                <form id="editForm">
                    <div class="form-group">
                        <label class="form-label">用户头像</label>
                        <div class="avatar-upload">
                            <img id="avatarPreview" 
                                 src="${user.avatar != null ? pageContext.request.contextPath.concat(user.avatar) : pageContext.request.contextPath.concat('/logo/Rabbit.svg')}" 
                                 alt="用户头像" 
                                 class="avatar-preview"
                                 onerror="this.src='${pageContext.request.contextPath}/logo/Rabbit.svg'">
                            <div class="avatar-actions">
                                <label for="avatarInput" class="upload-btn">选择图片</label>
                                <input type="file" id="avatarInput" accept="image/*">
                                <p class="upload-hint">支持 JPG、PNG 格式，文件大小不超过 2MB</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">用户名</label>
                        <input type="text" class="form-input" value="${user.username}" disabled>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">真实姓名</label>
                        <input type="text" name="realName" class="form-input" value="${user.realName}" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">手机号</label>
                        <input type="tel" name="phone" class="form-input" value="${user.phone}" pattern="[0-9]{11}" placeholder="请输入11位手机号">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">邮箱</label>
                        <input type="email" name="email" class="form-input" value="${user.email}" placeholder="请输入邮箱地址">
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary btn-large" onclick="history.back()">取消</button>
                        <button type="submit" class="btn btn-primary btn-large">保存</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    let uploadedAvatarPath = null;
    
    // 头像预览和上传
    document.getElementById('avatarInput').onchange = function(e) {
        const file = e.target.files[0];
        if (!file) return;
        
        // 验证文件类型
        if (!file.type.match('image.*')) {
            alert('请选择图片文件');
            return;
        }
        
        // 验证文件大小（2MB）
        if (file.size > 2 * 1024 * 1024) {
            alert('图片大小不能超过2MB');
            return;
        }
        
        // 预览图片
        const reader = new FileReader();
        reader.onload = function(e) {
            document.getElementById('avatarPreview').src = e.target.result;
        };
        reader.readAsDataURL(file);
        
        // 上传图片
        const formData = new FormData();
        formData.append('file', file);
        
        fetch('${pageContext.request.contextPath}/user/uploadAvatar', {
            method: 'POST',
            body: formData
        })
        .then(res => res.json())
        .then(result => {
            if (result.success) {
                uploadedAvatarPath = result.path;
                console.log('头像上传成功:', uploadedAvatarPath);
            } else {
                alert(result.message || '头像上传失败');
            }
        })
        .catch(err => {
            console.error('上传失败', err);
            alert('上传失败，请重试');
        });
    };
    
    // 提交表单
    document.getElementById('editForm').onsubmit = function(e) {
        e.preventDefault();
        
        const formData = new FormData(this);
        const data = {};
        formData.forEach((value, key) => {
            data[key] = value;
        });
        
        // 如果上传了新头像，添加到数据中
        if (uploadedAvatarPath) {
            data.avatar = uploadedAvatarPath;
            console.log('添加头像路径到提交数据:', uploadedAvatarPath);
        }
        
        console.log('准备提交的数据:', data);
        
        fetch('${pageContext.request.contextPath}/user/update', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(data)
        })
        .then(res => res.json())
        .then(result => {
            console.log('服务器响应:', result);
            alert(result.message);
            if (result.success) {
                location.href = '${pageContext.request.contextPath}/user/info';
            }
        })
        .catch(err => {
            console.error('更新失败', err);
            alert('更新失败，请重试');
        });
    };
</script>

</body>
</html>
