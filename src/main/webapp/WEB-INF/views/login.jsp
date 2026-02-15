<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>小兔鲜儿登录</title>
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
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        
        /* 背景装饰 */
        .bg-decoration-1 {
            position: absolute;
            top: -20%;
            left: -10%;
            width: 50%;
            height: 50%;
            background: rgba(34, 195, 155, 0.05);
            border-radius: 50%;
            filter: blur(100px);
            pointer-events: none;
        }
        
        .bg-decoration-2 {
            position: absolute;
            bottom: -20%;
            right: -10%;
            width: 50%;
            height: 50%;
            background: rgba(34, 195, 155, 0.1);
            border-radius: 50%;
            filter: blur(120px);
            pointer-events: none;
        }
        
        .container {
            width: 100%;
            max-width: 480px;
            padding: 16px;
            position: relative;
            z-index: 10;
        }
        
        .login-card {
            background: #fff;
            border-radius: 24px;
            box-shadow: 0 24px 60px -12px rgba(0,0,0,0.08);
            border: 1px solid #eff3f2;
            overflow: hidden;
            margin-bottom: 24px;
        }
        
        .login-header {
            padding: 40px 48px 24px;
            text-align: center;
        }
        
        .logo-wrapper {
            width: 64px;
            height: 64px;
            background: rgba(34, 195, 155, 0.1);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            transform: rotate(3deg);
            transition: transform 0.3s;
        }
        
        .logo-wrapper:hover {
            transform: rotate(0deg);
        }
        
        .logo-wrapper img {
            width: 36px;
            height: 36px;
            filter: invert(58%) sepia(73%) saturate(446%) hue-rotate(115deg) brightness(95%) contrast(89%);
        }
        
        .login-title {
            font-size: 24px;
            font-weight: 700;
            color: #121716;
            margin-bottom: 8px;
        }
        
        .login-subtitle {
            font-size: 14px;
            color: #65867e;
            font-weight: 500;
        }
        
        .login-form {
            padding: 0 48px 40px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: #65867e;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 6px;
            padding-left: 4px;
        }
        
        .input-wrapper {
            display: flex;
            align-items: center;
            background: #f8fcfb;
            border: 1px solid #dce5e3;
            border-radius: 12px;
            height: 48px;
            transition: all 0.2s;
        }
        
        .input-wrapper:focus-within {
            border-color: #22c39b;
            box-shadow: 0 0 0 1px #22c39b;
        }
        
        .input-icon {
            padding-left: 16px;
            color: #65867e;
            display: flex;
            align-items: center;
        }
        
        .input-icon svg {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        .form-input {
            flex: 1;
            border: none;
            background: transparent;
            padding: 0 16px;
            font-size: 16px;
            color: #121716;
            outline: none;
        }
        
        .form-input::placeholder {
            color: #a0b0ad;
        }
        
        .input-action {
            padding-right: 16px;
            color: #65867e;
            background: none;
            border: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            transition: color 0.2s;
        }
        
        .input-action:hover {
            color: #121716;
        }
        
        .input-action svg {
            width: 20px;
            height: 20px;
            fill: currentColor;
        }
        
        .captcha-row {
            display: flex;
            gap: 12px;
            align-items: center;
        }
        
        .captcha-input {
            flex: 1;
            min-width: 0;
        }
        
        .captcha-image {
            width: 120px;
            height: 48px;
            flex-shrink: 0;
            border-radius: 12px;
            border: 2px solid #dce5e3;
            overflow: hidden;
            cursor: pointer;
            position: relative;
            transition: all 0.2s;
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }
        
        .captcha-image:hover {
            border-color: #22c39b;
            box-shadow: 0 4px 12px rgba(34, 195, 155, 0.15);
            transform: translateY(-1px);
        }
        
        .captcha-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: opacity 0.2s;
        }
        
        .captcha-image:hover img {
            opacity: 0.7;
        }
        
        .captcha-refresh {
            position: absolute;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: opacity 0.2s;
            background: rgba(34, 195, 155, 0.05);
        }
        
        .captcha-image:hover .captcha-refresh {
            opacity: 1;
        }
        
        .captcha-refresh svg {
            width: 24px;
            height: 24px;
            fill: #22c39b;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.1));
            animation: rotate 0.6s ease-in-out;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .captcha-image:active .captcha-refresh svg {
            animation: rotate 0.6s ease-in-out;
        }
        
        .submit-btn {
            width: 100%;
            height: 56px;
            background: #22c39b;
            color: #fff;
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
            box-shadow: 0 8px 24px rgba(34, 195, 155, 0.25);
            transition: all 0.2s;
        }
        
        .submit-btn:hover {
            background: rgba(34, 195, 155, 0.9);
        }
        
        .submit-btn:active {
            transform: scale(0.98);
        }
        
        .submit-btn svg {
            width: 16px;
            height: 16px;
            fill: currentColor;
        }
        
        .register-link {
            margin-top: 16px;
            text-align: center;
            font-size: 14px;
            color: #65867e;
        }
        
        .register-link a {
            color: #22c39b;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s;
        }
        
        .register-link a:hover {
            color: rgba(34, 195, 155, 0.8);
            text-decoration: underline;
            text-decoration-thickness: 2px;
            text-underline-offset: 4px;
        }
        
        .footer {
            text-align: center;
            font-size: 12px;
            color: #65867e;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 16px;
        }
        
        .footer a {
            color: #65867e;
            text-decoration: none;
            transition: color 0.2s;
        }
        
        .footer a:hover {
            color: #121716;
        }
        
        .footer-divider {
            color: #dce5e3;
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
        
        .checkbox-wrapper {
            display: flex;
            align-items: center;
            cursor: pointer;
            user-select: none;
        }
        
        .checkbox-wrapper input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin: 0;
            margin-right: 8px;
            cursor: pointer;
            accent-color: #22c39b;
        }
        
        .checkbox-label {
            font-size: 14px;
            color: #65867e;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="bg-decoration-1"></div>
    <div class="bg-decoration-2"></div>
    
    <div class="container">
        <div class="login-card">
            <div class="login-header">
                <div class="logo-wrapper">
                    <img src="${pageContext.request.contextPath}/logo/Rabbit.svg" alt="小兔鲜儿">
                </div>
                <h1 class="login-title">欢迎回来</h1>
                <p class="login-subtitle">请登录您的小兔鲜儿账号</p>
            </div>
            
            <form class="login-form" id="loginForm">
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
                
                <div class="form-group">
                    <label class="form-label">密码</label>
                    <div class="input-wrapper">
                        <div class="input-icon">
                            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zM9 6c0-1.66 1.34-3 3-3s3 1.34 3 3v2H9V6zm9 14H6V10h12v10zm-6-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                            </svg>
                        </div>
                        <input type="password" class="form-input" id="password" name="password" placeholder="请输入密码" required>
                        <button type="button" class="input-action" onclick="togglePassword()">
                            <svg id="eyeIcon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M12 4.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5zM12 17c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5zm0-8c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3z"/>
                            </svg>
                        </button>
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="form-label">验证码</label>
                    <div class="captcha-row">
                        <div class="input-wrapper captcha-input">
                            <div class="input-icon">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6h1.9c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm0 12H6V10h12v10zm-6-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                                </svg>
                            </div>
                            <input type="text" class="form-input" id="verifyCode" name="verifyCode" placeholder="验证码" required>
                        </div>
                        <div class="captcha-image" onclick="refreshCaptcha()">
                            <img id="captchaImg" src="${pageContext.request.contextPath}/user/verifyCode" alt="验证码">
                            <div class="captcha-refresh">
                                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M17.65 6.35C16.2 4.9 14.21 4 12 4c-4.42 0-7.99 3.58-7.99 8s3.57 8 7.99 8c3.73 0 6.84-2.55 7.73-6h-2.08c-.82 2.33-3.04 4-5.65 4-3.31 0-6-2.69-6-6s2.69-6 6-6c1.66 0 3.14.69 4.22 1.78L13 11h7V4l-2.35 2.35z"/>
                                </svg>
                            </div>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="submit-btn">
                    <span>登 录</span>
                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/>
                    </svg>
                </button>
                
                <div class="register-link">
                    <span>还没有账号？</span>
                    <a href="${pageContext.request.contextPath}/user/toRegister">立即注册</a>
                </div>
            </form>
        </div>
        
        <div class="footer">
            <a href="#">帮助中心</a>
            <span class="footer-divider">•</span>
            <a href="#">隐私政策</a>
            <span class="footer-divider">•</span>
            <span style="opacity: 0.6;">© 2026 小兔鲜儿</span>
        </div>
    </div>
    
    <script>
        // 切换密码可见性
        function togglePassword() {
            const passwordInput = document.getElementById('password');
            const eyeIcon = document.getElementById('eyeIcon');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                eyeIcon.innerHTML = '<path d="M12 7c2.76 0 5 2.24 5 5 0 .65-.13 1.26-.36 1.83l2.92 2.92c1.51-1.26 2.7-2.89 3.43-4.75-1.73-4.39-6-7.5-11-7.5-1.4 0-2.74.25-3.98.7l2.16 2.16C10.74 7.13 11.35 7 12 7zM2 4.27l2.28 2.28.46.46C3.08 8.3 1.78 10.02 1 12c1.73 4.39 6 7.5 11 7.5 1.55 0 3.03-.3 4.38-.84l.42.42L19.73 22 21 20.73 3.27 3 2 4.27zM7.53 9.8l1.55 1.55c-.05.21-.08.43-.08.65 0 1.66 1.34 3 3 3 .22 0 .44-.03.65-.08l1.55 1.55c-.67.33-1.41.53-2.2.53-2.76 0-5-2.24-5-5 0-.79.2-1.53.53-2.2zm4.31-.78l3.15 3.15.02-.16c0-1.66-1.34-3-3-3l-.17.01z"/>';
            } else {
                passwordInput.type = 'password';
                eyeIcon.innerHTML = '<path d="M12 4.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5zM12 17c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5zm0-8c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3z"/>';
            }
        }
        
        // 刷新验证码
        function refreshCaptcha() {
            document.getElementById('captchaImg').src = '${pageContext.request.contextPath}/user/verifyCode?t=' + new Date().getTime();
        }
        
        // 表单提交
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            const verifyCode = document.getElementById('verifyCode').value;
            const errorMessage = document.getElementById('errorMessage');
            
            fetch('${pageContext.request.contextPath}/user/login', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'username=' + encodeURIComponent(username) + 
                      '&password=' + encodeURIComponent(password) + 
                      '&verifyCode=' + encodeURIComponent(verifyCode)
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    if (data.role === 1) {
                        // 管理员登录后跳转到后台控制台
                        location.href = '${pageContext.request.contextPath}/admin/dashboard';
                    } else {
                        // 普通用户跳转到首页
                        location.href = '${pageContext.request.contextPath}/';
                    }
                } else {
                    errorMessage.textContent = data.message || '登录失败，请重试';
                    errorMessage.classList.add('show');
                    refreshCaptcha();
                }
            })
            .catch(err => {
                console.error('登录失败', err);
                errorMessage.textContent = '登录失败，请重试';
                errorMessage.classList.add('show');
                refreshCaptcha();
            });
        });
    </script>
</body>
</html>
