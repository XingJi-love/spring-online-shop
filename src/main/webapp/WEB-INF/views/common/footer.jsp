<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!-- 页脚 -->
    <footer style="background: #fff; border-top: 1px solid #f0f0f0; margin-top: 80px;">
        <div class="container" style="padding: 60px 20px 40px;">
            <div style="display: grid; grid-template-columns: 2fr 1fr 1fr 1fr 1.5fr; gap: 60px; margin-bottom: 40px;">
                <!-- 品牌信息 -->
                <div>
                    <div style="display: flex; align-items: center; margin-bottom: 16px;">
                        <img src="${pageContext.request.contextPath}/logo/Rabbit.svg" alt="小兔鲜儿" style="width: 32px; height: 32px; margin-right: 8px; filter: invert(58%) sepia(73%) saturate(446%) hue-rotate(115deg) brightness(95%) contrast(89%);">
                        <span style="font-size: 20px; font-weight: 600; color: #27ba9b;">小兔鲜儿</span>
                    </div>
                    <p style="color: #999; font-size: 13px; line-height: 1.8; margin-bottom: 20px;">
                        致力于为全球用户提供新鲜健康的食材和优质的生活用品，让每一天都充满新鲜感。我们坚持产地直销，新鲜到家的理念，为您带来最优质的购物体验。
                    </p>
                </div>
                
                <!-- 购物指南 -->
                <div>
                    <h4 style="font-size: 14px; font-weight: 600; margin-bottom: 20px; color: #333;">购物指南</h4>
                    <ul style="list-style: none;">
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">购物流程</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">会员介绍</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">生活旅程/指南</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">常见问题</a></li>
                    </ul>
                </div>
                
                <!-- 配送方式 -->
                <div>
                    <h4 style="font-size: 14px; font-weight: 600; margin-bottom: 20px; color: #333;">配送方式</h4>
                    <ul style="list-style: none;">
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">上门自提</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">211限时达</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">配送服务查询</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">配送费收取标准</a></li>
                    </ul>
                </div>
                
                <!-- 售后服务 -->
                <div>
                    <h4 style="font-size: 14px; font-weight: 600; margin-bottom: 20px; color: #333;">售后服务</h4>
                    <ul style="list-style: none;">
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">售后政策</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">价格保护</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">退款说明</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">返修/退换货</a></li>
                        <li style="margin-bottom: 12px;"><a href="#" style="color: #666; font-size: 13px; transition: color 0.2s;">取消订单</a></li>
                    </ul>
                </div>
                
                <!-- 扫码下载APP -->
                <div>
                    <h4 style="font-size: 14px; font-weight: 600; margin-bottom: 20px; color: #333;">扫码下载APP</h4>
                    <div style="display: flex; gap: 12px; margin-bottom: 16px;">
                        <img src="${pageContext.request.contextPath}/img/app.png" alt="扫码下载APP" style="width: 100px; height: 100px; border-radius: 8px; border: 1px solid #e5e5e5;">
                    </div>
                    <div style="display: flex; gap: 8px;">
                        <a href="#" style="display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; background: #000; color: #fff; border-radius: 6px; font-size: 11px; transition: opacity 0.2s;">
                            <svg style="width: 14px; height: 14px; fill: currentColor;" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M17.05 20.28c-.98.95-2.05.8-3.08.35-1.09-.46-2.09-.48-3.24 0-1.44.62-2.2.44-3.06-.35C2.79 15.25 3.51 7.59 9.05 7.31c1.35.07 2.29.74 3.08.8 1.18-.24 2.31-.93 3.57-.84 1.51.12 2.65.72 3.4 1.8-3.12 1.87-2.38 5.98.48 7.13-.57 1.5-1.31 2.99-2.54 4.09l.01-.01zM12.03 7.25c-.15-2.23 1.66-4.07 3.74-4.25.29 2.58-2.34 4.5-3.74 4.25z"/>
                            </svg>
                            App Store
                        </a>
                        <a href="#" style="display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; background: #000; color: #fff; border-radius: 6px; font-size: 11px; transition: opacity 0.2s;">
                            <svg style="width: 14px; height: 14px; fill: currentColor;" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                <path d="M3 20.5v-17c0-.59.34-1.11.84-1.35L13.69 12l-9.85 9.85c-.5-.24-.84-.76-.84-1.35zm10.84-.85l2.32-2.32-9.85-9.85 7.53 12.17zm.81-.81l3.8-3.8c.48-.48.48-1.28 0-1.76l-3.8-3.8-2.32 2.32 2.32 7.04zm-10.5-15.5l9.85 9.85-2.32 2.32-7.53-12.17z"/>
                            </svg>
                            Android
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- 底部版权 -->
            <div style="padding-top: 30px; border-top: 1px solid #f0f0f0; display: flex; justify-content: space-between; align-items: center;">
                <div style="color: #999; font-size: 12px;">
                    <p>©2026 小兔鲜儿(xiaotuxian.com) All rights reserved.</p>
                </div>
                <div style="display: flex; gap: 20px; font-size: 12px; color: #999;">
                    <a href="#" style="color: #999; transition: color 0.2s;">隐私政策</a>
                    <span>•</span>
                    <a href="#" style="color: #999; transition: color 0.2s;">用户协议</a>
                    <span>•</span>
                    <a href="#" style="color: #999; transition: color 0.2s;">友情链接</a>
                </div>
            </div>
        </div>
    </footer>
    
    <style>
        footer a:hover {
            color: #27ba9b !important;
        }
    </style>
    
    <script>
        // 更新购物车数量
        function updateCartCount() {
            fetch('${pageContext.request.contextPath}/cart/count')
                .then(function(res) { return res.json(); })
                .then(function(data) {
                    const countEl = document.getElementById('cartCount');
                    if (countEl) {
                        if (data.count > 0) {
                            countEl.textContent = data.count;
                            countEl.style.display = 'flex';
                        } else {
                            countEl.style.display = 'none';
                        }
                    }
                })
                .catch(function(err) {
                    console.error('获取购物车数量失败', err);
                });
        }
        
        // 页面加载时更新购物车数量
        if (document.getElementById('cartCount')) {
            updateCartCount();
        }
    </script>
</body>
</html>
