-- 商品管理系统数据库设计
-- 创建数据库
DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_db;

-- 1. 用户表
CREATE TABLE tb_user (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) COMMENT '真实姓名',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    address VARCHAR(200) COMMENT '地址',
    avatar VARCHAR(255) DEFAULT NULL COMMENT '用户头像路径',
    role TINYINT DEFAULT 0 COMMENT '角色：0-普通用户，1-管理员',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_role (role),
    INDEX idx_status (status)
) COMMENT '用户表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. 商品分类表
CREATE TABLE tb_category (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    name VARCHAR(50) NOT NULL COMMENT '分类名称',
    description VARCHAR(200) COMMENT '分类描述',
    sort_order INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_status (status),
    INDEX idx_sort_order (sort_order)
) COMMENT '商品分类表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. 商品表
CREATE TABLE tb_product (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
    name VARCHAR(100) NOT NULL COMMENT '商品名称',
    category_id INT NOT NULL COMMENT '分类ID',
    price DECIMAL(10,2) NOT NULL COMMENT '价格',
    stock INT DEFAULT 0 COMMENT '库存',
    image VARCHAR(200) COMMENT '商品图片',
    description TEXT COMMENT '商品描述',
    status TINYINT DEFAULT 1 COMMENT '状态：0-下架，1-上架',
    sales INT DEFAULT 0 COMMENT '销量',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_category_id (category_id),
    INDEX idx_status (status),
    INDEX idx_sales (sales DESC),
    INDEX idx_price (price),
    INDEX idx_create_time (create_time DESC),
    FOREIGN KEY (category_id) REFERENCES tb_category(id) ON DELETE RESTRICT ON UPDATE CASCADE
) COMMENT '商品表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. 订单表
CREATE TABLE tb_order (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
    order_no VARCHAR(50) NOT NULL UNIQUE COMMENT '订单号',
    user_id INT NOT NULL COMMENT '用户ID',
    total_amount DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
    status TINYINT DEFAULT 0 COMMENT '订单状态：0-待支付，1-已支付，2-已发货，3-已完成，4-已取消',
    receiver_name VARCHAR(50) COMMENT '收货人姓名',
    receiver_phone VARCHAR(20) COMMENT '收货人电话',
    receiver_address VARCHAR(200) COMMENT '收货地址',
    remark VARCHAR(500) COMMENT '订单备注',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    pay_time DATETIME COMMENT '支付时间',
    ship_time DATETIME COMMENT '发货时间',
    complete_time DATETIME COMMENT '完成时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_order_no (order_no),
    INDEX idx_user_id (user_id),
    INDEX idx_status (status),
    INDEX idx_create_time (create_time DESC),
    FOREIGN KEY (user_id) REFERENCES tb_user(id) ON DELETE RESTRICT ON UPDATE CASCADE
) COMMENT '订单表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. 订单详情表
CREATE TABLE tb_order_item (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单详情ID',
    order_id INT NOT NULL COMMENT '订单ID',
    product_id INT NOT NULL COMMENT '商品ID',
    product_name VARCHAR(100) NOT NULL COMMENT '商品名称',
    product_image VARCHAR(200) COMMENT '商品图片',
    price DECIMAL(10,2) NOT NULL COMMENT '商品单价',
    quantity INT NOT NULL COMMENT '购买数量',
    subtotal DECIMAL(10,2) NOT NULL COMMENT '小计',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_order_id (order_id),
    INDEX idx_product_id (product_id),
    FOREIGN KEY (order_id) REFERENCES tb_order(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES tb_product(id) ON DELETE RESTRICT ON UPDATE CASCADE
) COMMENT '订单详情表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. 购物车表
CREATE TABLE tb_cart (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '购物车ID',
    user_id INT NOT NULL COMMENT '用户ID',
    product_id INT NOT NULL COMMENT '商品ID',
    quantity INT DEFAULT 1 COMMENT '数量',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_product_id (product_id),
    UNIQUE KEY uk_user_product (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES tb_user(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES tb_product(id) ON DELETE CASCADE ON UPDATE CASCADE
) COMMENT '购物车表' ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入初始数据
-- 插入管理员账号（密码已MD5加密，原密码为：123456）
INSERT INTO tb_user (username, password, real_name, role) VALUES 
('admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', 1),
('user1', 'e10adc3949ba59abbe56e057f20f883e', '张三', 0);

-- 插入商品分类
INSERT INTO tb_category (name, description, sort_order) VALUES 
('服装鞋帽', '服装鞋帽配饰', 1),
('美食零食', '美食零食糖果', 2),
('家居用品', '床上用品家居装饰', 3),
('厨房用品', '厨房餐具用具', 4),
('热销商品', '热销商品推荐', 5);

-- 插入商品数据（根据实际图片内容）
INSERT INTO tb_product (name, category_id, price, stock, image, description, sales) VALUES 
-- 床上用品类
('北极绒房间的彩虹全棉床单《房间的彩虹》床上用品', 3, 59.00, 100, '/product/home1.png', '纯棉舒适，彩虹格纹设计', 156),
('沃特曼毛绒玩具玩偶抱枕23cm小号粉色70332创意礼品', 3, 39.00, 80, '/product/home2.png', '可爱独角兽造型，柔软舒适', 89),
('水培植物玻璃花瓶大水养花瓶1903鲜花生活', 3, 19.00, 150, '/product/home3.png', '透明玻璃花瓶，适合水培植物', 234),
('韩版网红仙女友圈小皮筋森系头绳（三件套）个性配饰', 3, 29.00, 200, '/product/home4.png', '时尚发饰，多色可选', 178),
('竖纹透明仿真干花插花花瓶【透明】鲜花生活', 3, 39.99, 120, '/product/home5.png', '透明玻璃花瓶，适合干花装饰', 312),
('折叠简约家用简易书桌1.22米折叠桌二档【白色】生活日用', 3, 79.00, 60, '/product/home6.png', '可折叠书桌，节省空间', 145),
('自动吸水懒人花盆直径15cm鲜花生活', 3, 29.00, 180, '/product/home7.png', '自动吸水设计，方便养护', 98),
('百富帝byford碳化竹席凉席单只装48-74cm床上用品', 3, 39.00, 90, '/product/home8.png', '竹席凉席，夏季必备', 167),

-- 厨房用品类
('紫砂茶漏茶道茶叶过滤器【德善舍组】居家好物', 4, 210.00, 70, '/product/kitchen1.png', '紫砂材质，茶道配件', 234),
('简约贝壳果盘零食收纳盘【灰色】居家好物', 4, 32.00, 150, '/product/kitchen2.png', '创意贝壳造型，多功能收纳', 178),
('电动打奶泡器咖啡奶泡机KJBO-4居家好物', 4, 30.00, 100, '/product/kitchen3.png', '电动打奶泡，咖啡必备', 456),
('哈尔斯保温壶大容量家用304不锈钢居家好物', 4, 69.00, 80, '/product/kitchen4.png', '大容量保温壶，保温效果好', 567),
('龙泉青瓷碗碟盘餐具套装【碗+盘+杯子】居家好物', 4, 99.00, 60, '/product/kitchen5.png', '青瓷餐具套装，精美实用', 289),
('成风蛋糕模具家用套装6/8寸千层居家好物', 4, 35.00, 120, '/product/kitchen6.png', '蛋糕模具套装，烘焙必备', 198),
('托盘家用放茶杯水杯茶盘水果餐盘居家好物', 4, 12.00, 200, '/product/kitchen7.png', '多功能托盘，简约实用', 267),
('哈尔斯双层隔热便携水杯橙色/绿色居家好物', 4, 56.00, 90, '/product/kitchen8.png', '双层隔热，便携水杯', 345),

-- 服装鞋帽类
('男女情侣抗菌夜视休闲鞋36/37/38码新款服饰', 1, 719.00, 50, '/product/clothes1.png', '情侣款休闲鞋，多色可选', 234),
('jessyline2022秋装专柜款M码新款服饰', 1, 699.00, 40, '/product/clothes2.png', '秋装新款，时尚百搭', 178),
('高领纯羊毛针织打底衫毛衣S/M/L码新款服饰', 1, 229.00, 80, '/product/clothes3.png', '纯羊毛针织，保暖舒适', 456),
('潮流文艺袜子女纯棉船袜36-38居家日用', 1, 14.50, 300, '/product/clothes4.png', '纯棉船袜，舒适透气', 567),
('新款韩系设计感宽松衬衫裙M码 黑色新款服饰', 1, 179.00, 60, '/product/clothes5.png', '韩系设计，宽松舒适', 289),
('头层牛皮真皮百搭个性腰带120cm个性配饰', 1, 565.00, 30, '/product/clothes6.png', '真皮腰带，品质保证', 198),
('束态帆布ins潮百搭板鞋子36/37/38码新款服饰', 1, 99.99, 100, '/product/clothes7.png', '帆布板鞋，潮流百搭', 167),
('Descente迪桑特训练运动裤玩码 黑绿色/白色/蓝色新款服饰', 1, 269.00, 70, '/product/clothes8.png', '运动裤，舒适透气', 345),

-- 美食零食类
('双味千层，手抓饼烤肉组合240g/袋 4片装加热即食', 2, 89.00, 200, '/product/fresh1.png', '双味千层，加热即食', 456),
('云南甘蔗馒头红糖馒头220g/袋 5个装加热即食', 2, 9.00, 300, '/product/fresh2.png', '红糖馒头，香甜可口', 289),
('日式风味小圆饼圆形【海盐味】糖果零食', 2, 588.00, 100, '/product/fresh3.png', '日式小圆饼，海盐风味', 567),
('全麦奶油浓香小面包50g*12袋美味西点', 2, 69.00, 150, '/product/fresh4.png', '全麦面包，健康美味', 423),
('秘制外皮五福麻提大福点心150g/盒美味西点', 2, 39.99, 180, '/product/fresh5.png', '日式大福，软糯香甜', 334),
('水果面膜韩国蜂蜜柚子茶560g/瓶冲调饮品', 2, 29.00, 200, '/product/fresh6.png', '蜂蜜柚子茶，健康饮品', 278),
('浓情比利时巧克力礼盒装205克/盒糖果零食', 2, 120.00, 80, '/product/fresh7.png', '比利时巧克力，送礼佳品', 389),
('抹茶奶油小蛋糕礼盒装220克/盒美味西点', 2, 60.00, 120, '/product/fresh8.png', '抹茶蛋糕，精致美味', 412),

-- 防护用品类
('KN95级莫兰迪色防护口罩独立包装新款服饰', 5, 79.00, 500, '/product/goods1.png', 'KN95级防护，独立包装', 1234),
('紫檀外独板三层普洱茶盒居家好物', 5, 600.00, 50, '/product/goods2.png', '紫檀茶盒，高档收纳', 987),
('法拉蒙高颜值记事本可定制居家好物', 5, 59.00, 200, '/product/goods3.png', '高颜值记事本，可定制', 876),
('科技布布艺沙发居家好物', 5, 3500.00, 20, '/product/goods4.png', '科技布沙发，舒适耐用', 1567);

-- 插入一些测试订单数据
INSERT INTO tb_order (order_no, user_id, total_amount, status, receiver_name, receiver_phone, receiver_address) VALUES 
('ORD20231201001', 2, 926.00, 3, '张三', '13800138000', '北京市朝阳区xxx街道xxx号'),
('ORD20231202001', 2, 699.00, 2, '张三', '13800138000', '北京市朝阳区xxx街道xxx号');

INSERT INTO tb_order_item (order_id, product_id, product_name, product_image, price, quantity, subtotal) VALUES 
(1, 9, '男女情侣抗菌夜视休闲鞋36/37/38码', '/product/clothes1.png', 719.00, 1, 719.00),
(1, 1, '北极绒房间的彩虹全棉床单', '/product/home1.png', 59.00, 2, 118.00),
(1, 17, '双味千层，手抓饼烤肉组合240g/袋 4片装', '/product/fresh1.png', 89.00, 1, 89.00),
(2, 10, 'jessyline2022秋装专柜款M码', '/product/clothes2.png', 699.00, 1, 699.00);