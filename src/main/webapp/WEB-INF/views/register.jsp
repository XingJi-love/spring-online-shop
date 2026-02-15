<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>小兔鲜儿注册</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/img/favicon.ico">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background: #f6f8f7;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* 顶部导航 */
        .top-header {
            position: sticky;
            top: 0;
            z-index: 50;
            width: 100%;
            backdrop-filter: blur(12px);
            background: rgba(255, 255, 255, 0.8);
            border-bottom: 1px solid #dce5e3;
            padding: 16px 24px;
        }
        
        .header-content {
            max-width: 1280px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        
        .logo-section {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .logo-section img {
            width: 32px;
            height: 32px;
            filter: invert(58%) sepia(73%) saturate(446%) hue-rotate(115deg) brightness(95%) contrast(89%);
        }
        
        .logo-text {
            font-size: 20px;
            font-weight: 700;
            color: #121716;
        }
        
        .back-link {
            font-size: 14px;
            font-weight: 600;
            color: #65867e;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 4px;
            transition: color 0.2s;
        }
        
        .back-link:hover {
            color: #22c39b;
        }
        
        .back-link svg {
            width: 18px;
            height: 18px;
            fill: currentColor;
            transition: transform 0.2s;
        }
        
        .back-link:hover svg {
            transform: translateX(2px);
        }
        
        /* 主内容区 */
        .main-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 16px;
            position: relative;
            overflow: hidden;
        }
        
        /* 背景装饰 */
        .bg-decoration-1 {
            position: absolute;
            top: -20%;
            left: -10%;
            width: 600px;
            height: 600px;
            background: rgba(34, 195, 155, 0.05);
            border-radius: 50%;
            filter: blur(100px);
            pointer-events: none;
        }
        
        .bg-decoration-2 {
            position: absolute;
            bottom: -10%;
            right: -5%;
            width: 500px;
            height: 500px;
            background: rgba(147, 197, 253, 0.3);
            border-radius: 50%;
            filter: blur(80px);
            pointer-events: none;
        }
        
        .register-container {
            width: 100%;
            max-width: 520px;
            position: relative;
            z-index: 10;
        }
        
        .register-card {
            background: #fff;
            border-radius: 24px;
            box-shadow: 0 20px 40px -10px rgba(34, 195, 155, 0.1);
            border: 1px solid #dce5e3;
            padding: 40px 48px;
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 32px;
        }
        
        .register-title {
            font-size: 28px;
            font-weight: 700;
            color: #121716;
            margin-bottom: 8px;
        }
        
        .register-subtitle {
            font-size: 14px;
            color: #65867e;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #121716;
            margin-bottom: 6px;
            padding-left: 4px;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .input-wrapper {
            position: relative;
        }
        
        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #65867e;
            display: flex;
            align-items: center;
            pointer-events: none;
            transition: color 0.2s;
        }
        
        .input-wrapper:focus-within .input-icon {
            color: #22c39b;
        }
        
        .input-icon svg {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        .form-input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            background: #fff;
            border: 1px solid #dce5e3;
            border-radius: 12px;
            font-size: 16px;
            color: #121716;
            outline: none;
            transition: all 0.2s;
        }
        
        .form-input::placeholder {
            color: #a0b0ad;
        }
        
        .form-input:focus {
            border-color: #22c39b;
            box-shadow: 0 0 0 2px rgba(34, 195, 155, 0.2);
        }
        
        .password-wrapper {
            position: relative;
        }
        
        .password-wrapper .form-input {
            padding-right: 48px;
        }
        
        .password-toggle {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #a0b0ad;
            cursor: pointer;
            display: flex;
            align-items: center;
            transition: color 0.2s;
        }
        
        .password-toggle:hover {
            color: #121716;
        }
        
        .password-toggle svg {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        .password-strength {
            padding-top: 8px;
            padding-left: 4px;
        }
        
        .strength-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 6px;
        }
        
        .strength-label {
            font-size: 12px;
            font-weight: 500;
        }
        
        .strength-text {
            font-size: 10px;
            color: #65867e;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-weight: 700;
        }
        
        .strength-bars {
            display: flex;
            gap: 6px;
            height: 6px;
        }
        
        .strength-bar {
            flex: 1;
            background: #dce5e3;
            border-radius: 3px;
            transition: background 0.3s;
        }
        
        .strength-bar.active {
            background: #fbbf24;
        }
        
        .strength-weak .strength-label { color: #ef4444; }
        .strength-weak .strength-bar.active { background: #ef4444; }
        
        .strength-medium .strength-label { color: #f59e0b; }
        .strength-medium .strength-bar.active { background: #fbbf24; }
        
        .strength-strong .strength-label { color: #22c39b; }
        .strength-strong .strength-bar.active { background: #22c39b; }
        
        .submit-btn {
            width: 100%;
            padding: 16px 24px;
            background: #22c39b;
            color: #121716;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 32px;
            transition: all 0.2s;
        }
        
        .submit-btn:hover {
            background: #1ea886;
        }
        
        .submit-btn:active {
            transform: scale(0.98);
        }
        
        .submit-btn svg {
            width: 20px;
            height: 20px;
            fill: currentColor;
            transition: transform 0.2s;
        }
        
        .submit-btn:hover svg {
            transform: translateX(4px);
        }
        
        .terms-text {
            text-align: center;
            font-size: 12px;
            color: #65867e;
            margin-top: 24px;
            padding: 0 16px;
            line-height: 1.6;
        }
        
        .terms-text a {
            color: #22c39b;
            text-decoration: underline;
            text-decoration-color: rgba(34, 195, 155, 0.3);
            text-underline-offset: 2px;
            transition: color 0.2s;
        }
        
        .terms-text a:hover {
            color: #1ea886;
        }
        
        .login-link {
            text-align: center;
            margin-top: 32px;
            font-size: 14px;
            color: #121716;
        }
        
        .login-link a {
            color: #22c39b;
            font-weight: 700;
            text-decoration: none;
            margin-left: 4px;
            transition: all 0.2s;
        }
        
        .login-link a:hover {
            color: #1ea886;
            text-decoration: underline;
            text-underline-offset: 2px;
        }
        
        .footer {
            padding: 24px;
            text-align: center;
            border-top: 1px solid #dce5e3;
            background: rgba(255, 255, 255, 0.5);
        }
        
        .footer-text {
            font-size: 12px;
            color: #65867e;
        }
        
        .error-message {
            background: #fee;
            color: #c33;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 14px;
            margin-bottom: 20px;
            display: none;
        }
        
        .error-message.show {
            display: block;
        }
        
        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .register-card {
                padding: 32px 24px;
            }
            
            .top-header {
                padding: 12px 16px;
            }
        }
    </style>
</head>
<body>
    <!-- 顶部导航 -->
    <header class="top-header">
        <div class="header-content">
            <div class="logo-section">
                <img src="${pageContext.request.contextPath}/logo/Rabbit.svg" alt="小兔鲜儿">
                <span class="logo-text">小兔鲜儿</span>
            </div>
            <a href="${pageContext.request.contextPath}/user/toLogin" class="back-link">
                返回登录
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/>
                </svg>
            </a>
        </div>
    </header>
    
    <!-- 主内容 -->
    <main class="main-content">
        <div class="bg-decoration-1"></div>
        <div class="bg-decoration-2"></div>
        
        <div class="register-container">
            <div class="register-card">
                <div class="register-header">
                    <h1 class="register-title">创建您的账号</h1>
                    <p class="register-subtitle">立即加入新鲜生活</p>
                </div>
                
                <form id="registerForm">
                    <div id="errorMessage" class="error-message"></div>
                    
                    <div class="form-group">
                        <label class="form-label">用户名</label>
                        <div class="input-wrapper">
                            <div class="input-icon">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                                </svg>
                            </div>
                            <input type="text" class="form-input" id="username" name="username" placeholder="请输入用户名" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">真实姓名</label>
                            <div class="input-wrapper">
                                <div class="input-icon">
                                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 3c1.93 0 3.5 1.57 3.5 3.5S13.93 13 12 13s-3.5-1.57-3.5-3.5S10.07 6 12 6zm7 13H5v-.23c0-.62.28-1.2.76-1.58C7.47 15.82 9.64 15 12 15s4.53.82 6.24 2.19c.48.38.76.97.76 1.58V19z"/>
                                    </svg>
                                </div>
                                <input type="text" class="form-input" id="realName" name="realName" placeholder="请输入真实姓名" required>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">手机号</label>
                            <div class="input-wrapper">
                                <div class="input-icon">
                                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M17 1.01L7 1c-1.1 0-2 .9-2 2v18c0 1.1.9 2 2 2h10c1.1 0 2-.9 2-2V3c0-1.1-.9-1.99-2-1.99zM17 19H7V5h10v14z"/>
                                    </svg>
                                </div>
                                <input type="tel" class="form-input" id="phone" name="phone" placeholder="请输入手机号" required>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">邮箱地址</label>
                        <div class="input-wrapper">
                            <div class="input-icon">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
                                </svg>
                            </div>
                            <input type="email" class="form-input" id="email" name="email" placeholder="请输入邮箱">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">密码</label>
                        <div class="input-wrapper password-wrapper">
                            <div class="input-icon">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/>
                                </svg>
                            </div>
                            <input type="password" class="form-input" id="password" name="password" placeholder="请输入密码" required>
                            <button type="button" class="password-toggle" onclick="togglePassword('password', 'eyeIcon1')">
                                <svg id="eyeIcon1" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M12 4.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5zM12 17c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5zm0-8c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3z"/>
                                </svg>
                            </button>
                        </div>
                        <div class="password-strength" id="passwordStrength" style="display: none;">
                            <div class="strength-header">
                                <span class="strength-label" id="strengthLabel">强度：弱</span>
                                <span class="strength-text" id="strengthText">较弱</span>
                            </div>
                            <div class="strength-bars">
                                <div class="strength-bar" id="bar1"></div>
                                <div class="strength-bar" id="bar2"></div>
                                <div class="strength-bar" id="bar3"></div>
                                <div class="strength-bar" id="bar4"></div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">确认密码</label>
                        <div class="input-wrapper password-wrapper">
                            <div class="input-icon">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6h1.9c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2z"/>
                                </svg>
                            </div>
                            <input type="password" class="form-input" id="confirmPassword" name="confirmPassword" placeholder="请再次输入密码" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="submit-btn">
                        <span>立即注册</span>
                        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/>
                        </svg>
                    </button>
                    
                    <p class="terms-text">
                        注册即代表您同意小兔鲜儿的
                        <a href="#">服务条款</a> 和
                        <a href="#">隐私政策</a>。
                    </p>
                </form>
            </div>
            
            <div class="login-link">
                <span>已有账号？</span>
                <a href="${pageContext.request.contextPath}/user/toLogin">立即登录</a>
            </div>
        </div>
    </main>
    
    <footer class="footer">
        <p class="footer-text">© 2026 小兔鲜儿。保留所有权利。</p>
    </footer>
    
    <script>
        // 切换密码可见性
        function togglePassword(inputId, iconId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(iconId);
            
            if (input.type === 'password') {
                input.type = 'text';
                icon.innerHTML = '<path d="M12 7c2.76 0 5 2.24 5 5 0 .65-.13 1.26-.36 1.83l2.92 2.92c1.51-1.26 2.7-2.89 3.43-4.75-1.73-4.39-6-7.5-11-7.5-1.4 0-2.74.25-3.98.7l2.16 2.16C10.74 7.13 11.35 7 12 7zM2 4.27l2.28 2.28.46.46C3.08 8.3 1.78 10.02 1 12c1.73 4.39 6 7.5 11 7.5 1.55 0 3.03-.3 4.38-.84l.42.42L19.73 22 21 20.73 3.27 3 2 4.27zM7.53 9.8l1.55 1.55c-.05.21-.08.43-.08.65 0 1.66 1.34 3 3 3 .22 0 .44-.03.65-.08l1.55 1.55c-.67.33-1.41.53-2.2.53-2.76 0-5-2.24-5-5 0-.79.2-1.53.53-2.2zm4.31-.78l3.15 3.15.02-.16c0-1.66-1.34-3-3-3l-.17.01z"/>';
            } else {
                input.type = 'password';
                icon.innerHTML = '<path d="M12 4.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5zM12 17c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5zm0-8c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3z"/>';
            }
        }
        
        // 密码强度检测
        document.getElementById('password').addEventListener('input', function(e) {
            const password = e.target.value;
            const strengthDiv = document.getElementById('passwordStrength');
            const strengthLabel = document.getElementById('strengthLabel');
            const strengthText = document.getElementById('strengthText');
            const bars = [
                document.getElementById('bar1'),
                document.getElementById('bar2'),
                document.getElementById('bar3'),
                document.getElementById('bar4')
            ];
            
            if (password.length === 0) {
                strengthDiv.style.display = 'none';
                return;
            }
            
            strengthDiv.style.display = 'block';
            
            let strength = 0;
            if (password.length >= 6) strength++;
            if (password.length >= 10) strength++;
            if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
            if (/\d/.test(password)) strength++;
            if (/[^a-zA-Z0-9]/.test(password)) strength++;
            
            // 重置所有条
            bars.forEach(bar => bar.classList.remove('active'));
            strengthDiv.className = 'password-strength';
            
            if (strength <= 2) {
                strengthDiv.classList.add('strength-weak');
                strengthLabel.textContent = '强度：弱';
                strengthText.textContent = '较弱';
                bars[0].classList.add('active');
            } else if (strength <= 3) {
                strengthDiv.classList.add('strength-medium');
                strengthLabel.textContent = '强度：中';
                strengthText.textContent = '良好';
                bars[0].classList.add('active');
                bars[1].classList.add('active');
            } else {
                strengthDiv.classList.add('strength-strong');
                strengthLabel.textContent = '强度：强';
                strengthText.textContent = '优秀';
                bars.forEach(bar => bar.classList.add('active'));
            }
        });
        
        // 表单提交
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const username = document.getElementById('username').value;
            const realName = document.getElementById('realName').value;
            const phone = document.getElementById('phone').value;
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const errorMessage = document.getElementById('errorMessage');
            
            // 验证密码
            if (password !== confirmPassword) {
                errorMessage.textContent = '两次输入的密码不一致';
                errorMessage.classList.add('show');
                return;
            }
            
            // 验证手机号
            if (!/^1[3-9]\d{9}$/.test(phone)) {
                errorMessage.textContent = '请输入正确的手机号';
                errorMessage.classList.add('show');
                return;
            }
            
            fetch('${pageContext.request.contextPath}/user/register', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    username: username,
                    password: password,
                    realName: realName,
                    phone: phone,
                    email: email
                })
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    alert('注册成功！');
                    location.href = '${pageContext.request.contextPath}/user/toLogin';
                } else {
                    errorMessage.textContent = data.message || '注册失败，请重试';
                    errorMessage.classList.add('show');
                }
            })
            .catch(err => {
                console.error('注册失败', err);
                errorMessage.textContent = '注册失败，请重试';
                errorMessage.classList.add('show');
            });
        });
    </script>
</body>
</html>
