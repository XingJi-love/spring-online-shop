# 在线商城管理系统 - SSM版本

## 项目简介

这是一个基于SSM（Spring + Spring MVC + MyBatis）框架开发的在线商城管理系统，提供完整的电商功能，包括商品浏览、购物车、订单管理以及后台管理等功能。

## 技术栈

### 后端技术
- **Spring 5.3.20** - IoC容器和依赖注入
- **Spring MVC** - MVC框架和RESTful API
- **MyBatis 3.5.10** - ORM框架
- **MySQL 5.7+** - 关系型数据库
- **Druid** - 数据库连接池
- **Maven** - 项目构建和依赖管理

### 前端技术
- **JSP** - 页面展示
- **JSTL + EL** - JSP标签库
- **JavaScript** - 页面交互
- **Ajax** - 异步请求

### 开发工具
- **IntelliJ IDEA** - 开发IDE
- **Tomcat 8.5+** - Web服务器
- **Git** - 版本控制

## 项目结构

```
shop-ssm/
├── src/main/
│   ├── java/com/shop/
│   │   ├── controller/          # Spring MVC控制器
│   │   │   ├── admin/          # 后台管理控制器
│   │   │   ├── IndexController.java
│   │   │   ├── UserController.java
│   │   │   ├── ProductController.java
│   │   │   ├── CartController.java
│   │   │   └── OrderController.java
│   │   ├── service/            # 业务逻辑层
│   │   │   ├── impl/           # Service实现类
│   │   │   ├── UserService.java
│   │   │   ├── ProductService.java
│   │   │   ├── CategoryService.java
│   │   │   ├── OrderService.java
│   │   │   └── CartService.java
│   │   ├── mapper/             # MyBatis Mapper接口
│   │   │   ├── UserMapper.java
│   │   │   ├── ProductMapper.java
│   │   │   ├── CategoryMapper.java
│   │   │   ├── OrderMapper.java
│   │   │   ├── OrderItemMapper.java
│   │   │   └── CartMapper.java
│   │   ├── domain/             # 实体类
│   │   │   ├── User.java
│   │   │   ├── Product.java
│   │   │   ├── Category.java
│   │   │   ├── Order.java
│   │   │   ├── OrderItem.java
│   │   │   ├── Cart.java
│   │   │   └── PageBean.java
│   │   ├── interceptor/        # 拦截器
│   │   │   ├── LoginInterceptor.java
│   │   │   └── AdminInterceptor.java
│   │   └── utils/              # 工具类
│   │       ├── JDBCUtils.java
│   │       ├── MD5Utils.java
│   │       └── VerifyCodeUtils.java
│   ├── resources/
│   │   ├── spring/
│   │   │   ├── spring-context.xml      # Spring核心配置
│   │   │   └── spring-mvc.xml          # Spring MVC配置
│   │   ├── mybatis/
│   │   │   ├── mybatis-config.xml      # MyBatis配置
│   │   │   └── mapper/                 # Mapper XML文件
│   │   ├── jdbc.properties             # 数据库配置
│   │   └── logback.xml                 # 日志配置
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── views/                  # JSP页面
│       │   │   ├── admin/             # 后台页面
│       │   │   └── *.jsp              # 前台页面
│       │   └── web.xml                # Web配置
│       ├── product/                    # 商品图片
│       ├── static/                     # 静态资源
│       └── index.jsp                   # 首页
├── database/
│   └── shop_db.sql                     # 数据库脚本
├── pom.xml                             # Maven配置
└── README.md                           # 项目说明
```

## 功能模块

### 前台功能
- ✅ 用户注册/登录（含验证码）
- ✅ 个人信息管理
- ✅ 密码修改
- ✅ 商品浏览（分页、搜索、分类筛选）
- ✅ 商品详情查看
- ✅ 购物车管理（添加、修改、删除）
- ✅ 订单创建
- ✅ 订单查询
- ✅ 订单详情查看

### 后台功能
- ✅ 管理员登录
- ✅ 商品管理（增删改查、上下架）
- ✅ 分类管理（增删改查）
- ✅ 订单管理（查看、状态更新）
- ✅ 用户管理（查看、启用/禁用）

## 快速开始

### 1. 环境要求
- JDK 1.8+
- Maven 3.6+
- MySQL 5.7+
- Tomcat 8.5+

### 2. 数据库配置

**创建数据库：**
```sql
CREATE DATABASE shop_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

**导入数据：**
```bash
mysql -u root -p shop_db < database/shop_db.sql
```

**修改配置：**
编辑 `src/main/resources/jdbc.properties`
```properties
jdbc.username=root
jdbc.password=你的密码
```

### 3. 构建项目

```bash
# 下载依赖
mvn clean install

# 编译项目
mvn clean compile

# 打包项目
mvn clean package
```

### 4. 部署运行

**方式一：IDEA运行**
1. 配置Tomcat服务器
2. 部署war exploded
3. 启动Tomcat
4. 访问 http://localhost:8080/shop-ssm/

**方式二：Tomcat部署**
1. 复制 `target/shop-ssm.war` 到 `$TOMCAT_HOME/webapps/`
2. 启动Tomcat
3. 访问 http://localhost:8080/shop-ssm/

### 5. 测试账号

**创建管理员账号：**
```sql
INSERT INTO tb_user (username, password, real_name, role, status) 
VALUES ('admin', MD5('admin123'), '管理员', 1, 1);
```

**创建测试用户：**
```sql
INSERT INTO tb_user (username, password, real_name, role, status) 
VALUES ('test', MD5('123456'), '测试用户', 0, 1);
```

## API接口

### 用户相关
- `POST /user/login` - 用户登录
- `POST /user/register` - 用户注册
- `GET /user/verifyCode` - 获取验证码
- `GET /user/logout` - 退出登录
- `GET /user/info` - 个人信息
- `POST /user/update` - 更新信息
- `POST /user/changePassword` - 修改密码

### 商品相关
- `GET /product/list` - 商品列表
- `GET /product/detail/{id}` - 商品详情

### 购物车相关
- `POST /cart/add` - 添加到购物车
- `GET /cart/list` - 查看购物车
- `POST /cart/updateQuantity` - 更新数量
- `DELETE /cart/delete/{id}` - 删除商品

### 订单相关
- `POST /order/create` - 创建订单
- `GET /order/list` - 订单列表
- `GET /order/detail/{id}` - 订单详情
- `PUT /order/cancel/{id}` - 取消订单

### 后台管理
- `GET /admin/product/list` - 商品管理
- `POST /admin/product/add` - 添加商品
- `POST /admin/product/update` - 更新商品
- `DELETE /admin/product/delete/{id}` - 删除商品
- `GET /admin/category/list` - 分类管理
- `GET /admin/order/list` - 订单管理
- `GET /admin/user/list` - 用户管理

## 核心特性

### 1. 依赖注入
使用Spring IoC容器管理对象，实现松耦合：
```java
@Service
public class UserServiceImpl implements UserService {
    @Autowired
    private UserMapper userMapper;
}
```

### 2. 声明式事务
使用@Transactional注解管理事务：
```java
@Service
@Transactional
public class OrderServiceImpl implements OrderService {
    // 方法自动开启事务
}
```

### 3. ORM映射
使用MyBatis简化数据库操作：
```xml
<select id="findById" resultMap="BaseResultMap">
    SELECT * FROM tb_user WHERE id = #{id}
</select>
```

### 4. RESTful API
使用Spring MVC注解支持REST风格：
```java
@GetMapping("/product/detail/{id}")
public String detail(@PathVariable Integer id, Model model) {
    // ...
}
```

### 5. 拦截器
使用Spring MVC拦截器实现权限控制：
```java
public class LoginInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, 
                            HttpServletResponse response, 
                            Object handler) {
        // 登录验证
    }
}
```

## 项目文档

- **SSM重构说明.md** - 详细的架构说明和技术选型
- **迁移指南.md** - 从旧架构迁移的代码对照
- **快速启动指南.md** - 详细的启动教程
- **迁移完成报告.md** - 迁移工作总结
- **启动前检查清单.md** - 启动前的完整检查清单

## 常见问题

### 1. 404错误
- 检查Controller的@RequestMapping路径
- 检查JSP文件是否在WEB-INF/views目录
- 检查视图解析器配置

### 2. 500错误
- 查看控制台日志
- 检查Spring配置文件
- 检查数据库连接

### 3. Bean注入失败
- 检查@Service、@Controller注解
- 检查包扫描配置
- 检查Spring配置文件加载

### 4. MyBatis映射错误
- 检查Mapper接口和XML的namespace
- 检查方法名是否一致
- 开启驼峰命名自动映射

## 技术支持

### 官方文档
- Spring: https://spring.io/projects/spring-framework
- Spring MVC: https://docs.spring.io/spring-framework/docs/current/reference/html/web.html
- MyBatis: https://mybatis.org/mybatis-3/zh/index.html
- Maven: https://maven.apache.org/guides/

### 常用命令
```bash
# Maven
mvn clean                    # 清理
mvn compile                  # 编译
mvn package                  # 打包
mvn install                  # 安装

# Tomcat
startup.bat/startup.sh       # 启动
shutdown.bat/shutdown.sh     # 关闭
```

## 开发计划

### 已完成
- ✅ SSM框架搭建
- ✅ 用户管理功能
- ✅ 商品管理功能
- ✅ 购物车功能
- ✅ 订单管理功能
- ✅ 后台管理功能

### 待优化
- ⏳ 添加全局异常处理
- ⏳ 添加参数验证
- ⏳ 添加操作日志
- ⏳ 优化分页显示
- ⏳ 添加图片上传功能
- ⏳ 前后端分离改造

## 版本历史

### v2.0.0 (2026-01-17)
- 重构为SSM框架
- 使用Spring IoC和AOP
- 使用MyBatis ORM
- 使用Maven管理依赖
- 添加拦截器
- 添加日志管理

### v1.0.0 (2024-12)
- 初始版本
- 使用JSP + Servlet
- 使用JDBC操作数据库

## 许可证

本项目仅供学习交流使用。

## 联系方式

如有问题或建议，欢迎反馈。

---