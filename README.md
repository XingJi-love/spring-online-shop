# 小兔鲜儿商城（shop-ssm）

<p align="center">
  <img src="src/main/webapp/logo/Rabbit.svg" width="120" alt="小兔鲜儿 Logo" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-17-007396?logo=openjdk&logoColor=white" alt="Java 17" />
  <img src="https://img.shields.io/badge/Spring-6.1.3-6DB33F?logo=spring&logoColor=white" alt="Spring 6.1.3" />
  <img src="https://img.shields.io/badge/MyBatis-3.5.16-DC382D" alt="MyBatis 3.5.16" />
  <img src="https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white" alt="MySQL 8.0" />
  <img src="https://img.shields.io/badge/Build-Maven-C71A36?logo=apachemaven&logoColor=white" alt="Maven" />
</p>

一个基于 **Spring + Spring MVC + MyBatis（SSM）** 的电商系统，包含：

- 前台用户端：商品浏览、购物车、下单、订单管理、个人中心
- 后台管理端：商品/订单/用户/分类管理 + 数据看板
- 完整 MVC 分层：Controller / Service / Mapper / JSP 页面

适合用于 SSM 课程设计、Java Web 项目实战、简历项目展示。

## 功能概览

### 前台用户端

- 用户注册、登录、退出（含验证码）
- 商品列表（分页、分类、关键字、价格区间、排序）
- 商品详情页
- 购物车（添加、修改数量、删除、批量删除、清空、数量统计）
- 订单创建、订单列表、订单详情
- 订单状态流转：取消、支付、确认收货、删除
- 个人中心：资料修改、密码修改、头像上传

### 后台管理端

- 后台控制台（总订单、销售额、用户数、商品数、7 日趋势、热销商品等）
- 商品管理（分页、筛选、增删改、上下架）
- 订单管理（分页、详情、状态更新、删除）
- 用户管理（分页、启用/禁用、删除）
- 分类管理（列表、增删改）
- 权限控制：管理员拦截器保护 `/admin/**`

## 技术栈

| 层 | 技术 |
|---|---|
| 后端框架 | Spring 6.1.3、Spring MVC |
| 持久层 | MyBatis 3.5.16、MyBatis-Spring 3.0.3 |
| 数据库 | MySQL 8.0、Druid 连接池 |
| 视图层 | JSP、JSTL、JavaScript、Ajax |
| 构建工具 | Maven（WAR 打包） |
| 运行环境 | JDK 17、Jakarta Servlet 6.0、Tomcat 10.1+ |

## 系统架构

```text
Browser/JSP
    -> Spring MVC Controller
        -> Service (@Transactional)
            -> MyBatis Mapper
                -> MySQL
```

## 项目结构

```text
shop-ssm
├─ src/main/java/com/shop
│  ├─ controller            # 前台控制器
│  ├─ controller/admin      # 后台控制器
│  ├─ service               # 业务接口
│  ├─ service/impl          # 业务实现
│  ├─ mapper                # MyBatis Mapper 接口
│  ├─ domain                # 实体类
│  └─ interceptor           # 登录/管理员拦截器
├─ src/main/resources
│  ├─ spring                # Spring & Spring MVC 配置
│  ├─ mybatis/mapper        # MyBatis XML
│  └─ jdbc.properties       # 数据库连接配置
├─ src/main/webapp
│  ├─ WEB-INF/views         # JSP 页面（前台 + 后台）
│  ├─ product               # 商品图片
│  ├─ avatar                # 用户头像上传目录
│  ├─ logo/img/lb/css       # 静态资源
│  └─ WEB-INF/web.xml       # Web 配置
├─ database/shop_db.sql     # 数据库脚本（建库 + 表结构 + 初始化数据）
└─ pom.xml
```

## 快速开始

### 1. 环境要求

- JDK 17+
- Maven 3.8+
- MySQL 8.0+
- Tomcat 10.1+

> 说明：项目使用 `jakarta.servlet`（Servlet 6.0），建议使用 Tomcat 10.1 及以上版本。

### 2. 克隆项目

```bash
git clone <your-repo-url>
cd shop-ssm
```

### 3. 初始化数据库

`database/shop_db.sql` 已包含建库、建表和初始数据。

```bash
mysql -u root -p < database/shop_db.sql
```

### 4. 修改数据库连接

编辑 `src/main/resources/jdbc.properties`：

```properties
jdbc.url=jdbc:mysql://localhost:3306/shop_db?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8
jdbc.username=root
jdbc.password=你的数据库密码
```

### 5. 构建项目

```bash
mvn clean package -DskipTests
```

打包完成后生成：`target/shop-ssm.war`

### 6. 部署运行

将 `target/shop-ssm.war` 部署到 Tomcat 的 `webapps/` 目录，启动 Tomcat 后访问：

```text
http://localhost:8080/shop-ssm/
```

## 默认测试账号

数据库脚本中预置了两个账号（密码均为 `123456`，MD5 存储）：

| 账号 | 密码 | 角色 |
|---|---|---|
| admin | 123456 | 管理员 |
| user1 | 123456 | 普通用户 |

## 主要路由入口

### 前台

- `/`、`/index`：首页
- `/user/toLogin`：登录页
- `/user/toRegister`：注册页
- `/product/list`：商品列表
- `/product/detail?id=xx`：商品详情
- `/cart/list`：购物车
- `/order/list`：我的订单
- `/user/info`：个人中心

### 后台

- `/admin/dashboard`：管理控制台
- `/admin/product/list`：商品管理
- `/admin/order/list`：订单管理
- `/admin/user/list`：用户管理
- `/admin/category/list`：分类管理

## 订单状态说明

| 状态码 | 含义 |
|---|---|
| 0 | 待支付 |
| 1 | 已支付 / 待发货 |
| 2 | 已发货 |
| 3 | 已完成 |
| 4 | 已取消 |

## 开发说明

- 项目已配置登录拦截器与管理员拦截器：
  - 登录拦截：除首页、登录/注册、部分商品展示和静态资源外，其他路径需要登录
  - 管理员拦截：`/admin/**` 仅管理员可访问
- 头像上传接口为 `/user/uploadAvatar`，文件会保存到运行目录的 `/avatar` 下，并尝试同步到源码目录
- 日志配置文件：`src/main/resources/logback.xml`

## 常见问题

### 1. JSP 无法访问 / 报 404

优先检查是否使用了 **Tomcat 10.1+**，以及访问路径是否为：
`http://localhost:8080/shop-ssm/`

### 2. 登录验证码校验失败

确认是否开启了浏览器 Cookie，并确保验证码请求与登录请求在同一会话中。

### 3. 数据库连接失败

检查：

- MySQL 是否启动
- `jdbc.properties` 用户名/密码是否正确
- `shop_db` 是否已成功导入

## 项目定位

本项目主要用于学习与演示，不包含生产级安全加固（如完整权限系统、限流、审计、分布式事务等）。

如你计划用于生产，请先补齐安全和工程化能力后再上线。

---

如果这个仓库要用于求职展示，建议在 `docs/` 目录补充以下内容：

- 页面截图（首页、购物车、后台看板）
- 数据库 ER 图
- 关键业务流程图（下单/支付/发货）
