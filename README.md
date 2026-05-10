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

一个基于 **Spring + Spring MVC + MyBatis（SSM）** 的电商系统，包含前台用户端与后台管理端，采用完整 MVC 分层架构，适合 SSM 课程设计、Java Web 项目实战与简历项目展示。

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

- 控制台看板（总订单、销售额、用户数、商品数、7 日趋势、热销商品、分类占比）
- 商品管理（分页、筛选、增删改、上下架）
- 订单管理（分页、详情、状态更新、删除）
- 用户管理（分页、启用/禁用、删除）
- 分类管理（列表、增删改）
- 权限控制：登录拦截器 + 管理员拦截器

## 技术栈

| 层 | 技术 |
|---|---|
| 后端框架 | Spring 6.1.3、Spring MVC |
| 持久层 | MyBatis 3.5.16、MyBatis-Spring 3.0.3 |
| 数据库 | MySQL 8.0、Druid 连接池 1.2.16 |
| 视图层 | JSP、JSTL 3.0、Ajax |
| JSON | Jackson 2.14.2 |
| 日志 | SLF4J 1.7.36、Logback 1.2.11 |
| 构建工具 | Maven（WAR 打包） |
| 运行环境 | JDK 17、Jakarta Servlet 6.0、Tomcat 10.1+ |

## 系统架构

```mermaid
graph TB
    subgraph 表现层
        A[Browser / JSP 页面]
    end

    subgraph 控制层
        B[前台 Controller]
        C[后台 Admin Controller]
    end

    subgraph 拦截器层
        I1[LoginInterceptor<br/>登录拦截]
        I2[AdminInterceptor<br/>管理员权限拦截]
    end

    subgraph 业务层
        D[Service 接口]
        E[ServiceImpl 实现<br/>@Transactional]
    end

    subgraph 持久层
        F[MyBatis Mapper 接口]
        G[Mapper XML]
    end

    subgraph 数据层
        H[(MySQL 8.0<br/>Druid 连接池)]
    end

    A -->|HTTP 请求| I1
    I1 -->|已登录| I2
    I2 -->|非 /admin/*| B
    I2 -->|/admin/*| C
    B --> D
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
```

## 数据库 ER 图

```mermaid
erDiagram
    tb_user {
        INT id PK "主键"
        VARCHAR username UK "用户名"
        VARCHAR password "密码(MD5)"
        VARCHAR real_name "真实姓名"
        VARCHAR phone "手机号"
        VARCHAR email "邮箱"
        VARCHAR address "地址"
        VARCHAR avatar "头像路径"
        TINYINT role "0普通用户 1管理员"
        TINYINT status "0禁用 1启用"
        DATETIME create_time "创建时间"
        DATETIME update_time "更新时间"
    }

    tb_category {
        INT id PK "主键"
        VARCHAR name "分类名称"
        VARCHAR description "分类描述"
        INT sort_order "排序"
        TINYINT status "0禁用 1启用"
        DATETIME create_time "创建时间"
        DATETIME update_time "更新时间"
    }

    tb_product {
        INT id PK "主键"
        VARCHAR name "商品名称"
        INT category_id FK "分类ID"
        DECIMAL price "价格"
        INT stock "库存"
        VARCHAR image "商品图片"
        TEXT description "商品描述"
        TINYINT status "0下架 1上架"
        INT sales "销量"
        DATETIME create_time "创建时间"
        DATETIME update_time "更新时间"
    }

    tb_cart {
        INT id PK "主键"
        INT user_id FK "用户ID"
        INT product_id FK "商品ID"
        INT quantity "数量"
        DATETIME create_time "创建时间"
        DATETIME update_time "更新时间"
    }

    tb_order {
        INT id PK "主键"
        VARCHAR order_no UK "订单号"
        INT user_id FK "用户ID"
        DECIMAL total_amount "总金额"
        TINYINT status "0待支付 1已支付 2已发货 3已完成 4已取消"
        VARCHAR receiver_name "收货人"
        VARCHAR receiver_phone "收货电话"
        VARCHAR receiver_address "收货地址"
        VARCHAR remark "备注"
        DATETIME create_time "创建时间"
        DATETIME pay_time "支付时间"
        DATETIME ship_time "发货时间"
        DATETIME complete_time "完成时间"
        DATETIME update_time "更新时间"
    }

    tb_order_item {
        INT id PK "主键"
        INT order_id FK "订单ID"
        INT product_id FK "商品ID"
        VARCHAR product_name "商品名称快照"
        VARCHAR product_image "商品图片快照"
        DECIMAL price "单价快照"
        INT quantity "数量"
        DECIMAL subtotal "小计"
        DATETIME create_time "创建时间"
    }

    tb_category ||--o{ tb_product : "1:N (RESTRICT)"
    tb_user ||--o{ tb_order : "1:N (RESTRICT)"
    tb_user ||--o{ tb_cart : "1:N (CASCADE)"
    tb_product ||--o{ tb_cart : "1:N (CASCADE)"
    tb_product ||--o{ tb_order_item : "1:N (RESTRICT)"
    tb_order ||--o{ tb_order_item : "1:N (CASCADE)"
```

## 订单状态流转

```mermaid
stateDiagram-v2
    [*] --> 待支付 : 创建订单
    待支付 --> 已支付 : 用户付款
    待支付 --> 已取消 : 取消订单
    已支付 --> 已发货 : 管理员发货
    已支付 --> 已取消 : 取消订单
    已发货 --> 已完成 : 用户确认收货
    已取消 --> [*]
    已完成 --> [*]
```

## 权限控制流程

```mermaid
sequenceDiagram
    actor U as 用户
    participant I1 as LoginInterceptor
    participant I2 as AdminInterceptor
    participant C as Controller

    U->>I1 : 访问任意页面
    alt Session 中有 user
        I1->>I2 : 放行，传递请求
        alt 路径匹配 /admin/**
            alt user.role == 1 (管理员)
                I2->>C : 放行
                C-->>U : 返回管理页面
            else user.role != 1
                I2-->>U : 403 无权限，跳转首页
            end
        else 非 /admin/**
            I2->>C : 放行
            C-->>U : 返回页面
        end
    else Session 中无 user
        I1-->>U : 未登录，跳转登录页
    end
```

## 项目结构

```text
shop-ssm
├─ src/main/java/com/shop
│  ├─ controller              # 前台控制器（Index/Product/Cart/Order/User）
│  ├─ controller/admin        # 后台控制器（Dashboard/Product/Category/Order/User）
│  ├─ service                 # 业务接口
│  ├─ service/impl            # 业务实现（@Transactional）
│  ├─ mapper                  # MyBatis Mapper 接口（含 DashboardMapper）
│  ├─ domain                  # 实体类（User/Product/Category/Cart/Order/OrderItem/PageBean）
│  └─ interceptor             # LoginInterceptor / AdminInterceptor
├─ src/main/resources
│  ├─ spring                  # Spring & Spring MVC XML 配置
│  ├─ mybatis/mapper          # MyBatis SQL XML 映射文件
│  ├─ jdbc.properties         # 数据库连接配置
│  └─ logback.xml             # 日志配置
├─ src/main/webapp
│  ├─ WEB-INF/views           # JSP 页面（前台 12 + 后台 8 + 公共 2）
│  │  ├─ admin/               # 后台管理页面
│  │  └─ common/              # header.jsp / footer.jsp
│  ├─ product                 # 商品图片资源
│  ├─ avatar                  # 用户头像上传目录
│  ├─ logo/img/lb/css/js      # 静态资源（Logo/图片/样式/脚本）
│  └─ WEB-INF/web.xml         # Web 部署描述符
├─ database/shop_db.sql       # 数据库脚本（建库 + 建表 + 索引 + 初始数据）
└─ pom.xml                    # Maven 项目配置
```

## 快速开始

### 1. 环境要求

- JDK 17+
- Maven 3.8+
- MySQL 8.0+
- Tomcat 10.1+

> 项目使用 `jakarta.servlet`（Servlet 6.0），必须使用 Tomcat 10.1 及以上版本。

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

数据库脚本预置了两个账号（密码均为 `123456`，MD5 存储）：

| 账号 | 密码 | 角色 |
|---|---|---|
| admin | 123456 | 管理员 |
| user1 | 123456 | 普通用户 |

## 主要路由入口

### 前台

| 路由 | 说明 |
|---|---|
| `/`、`/index` | 首页 |
| `/user/toLogin` | 登录页 |
| `/user/toRegister` | 注册页 |
| `/product/list` | 商品列表 |
| `/product/detail?id=xx` | 商品详情 |
| `/cart/list` | 购物车 |
| `/order/list` | 我的订单 |
| `/order/detail?id=xx` | 订单详情 |
| `/user/info` | 个人中心 |

### 后台

| 路由 | 说明 |
|---|---|
| `/admin/dashboard` | 管理控制台 |
| `/admin/product/list` | 商品管理 |
| `/admin/order/list` | 订单管理 |
| `/admin/user/list` | 用户管理 |
| `/admin/category/list` | 分类管理 |

## REST API 接口

### 购物车 `/cart`

| 方法 | 路径 | 说明 |
|---|---|---|
| POST | `/cart/add` | 添加商品到购物车 |
| GET | `/cart/list` | 查看购物车列表 |
| POST | `/cart/update` | 更新商品数量 |
| POST | `/cart/delete/{id}` | 删除单个商品 |
| POST | `/cart/deleteBatch` | 批量删除 |
| DELETE | `/cart/clear` | 清空购物车 |
| GET | `/cart/count` | 获取购物车数量 |

### 订单 `/order`

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/order/toCreate` | 创建订单页面 |
| POST | `/order/create` | 提交订单 |
| GET | `/order/list` | 订单列表（分页+状态筛选） |
| GET | `/order/detail` | 订单详情 |
| POST | `/order/pay` | 支付订单 |
| POST | `/order/cancel` | 取消订单 |
| POST | `/order/confirm` | 确认收货 |
| POST | `/order/delete` | 删除订单 |

### 用户 `/user`

| 方法 | 路径 | 说明 |
|---|---|---|
| POST | `/user/login` | 用户登录 |
| POST | `/user/register` | 用户注册 |
| GET | `/user/verifyCode` | 获取验证码图片 |
| GET | `/user/logout` | 退出登录 |
| POST | `/user/update` | 更新个人信息 |
| POST | `/user/changePassword` | 修改密码 |
| POST | `/user/uploadAvatar` | 上传头像 |

## Spring 容器架构

项目采用 **双容器** 设计，Spring 父容器管理 Service/Mapper/事务，Spring MVC 子容器管理 Controller：

```mermaid
graph TB
    subgraph Web 层
        DS[DispatcherServlet<br/>url-pattern: /]
        subgraph spring-mvc.xml
            MVC[Controller 层<br/>视图解析器<br/>拦截器<br/>文件上传解析器<br/>静态资源映射]
        end
    end

    subgraph 核心层
        CL[ContextLoaderListener]
        subgraph spring-context.xml
            CORE[DataSource / Druid<br/>SqlSessionFactory<br/>MapperScanner<br/>事务管理器<br/>Service / Config]
        end
    end

    CL --> CORE
    DS --> MVC
    MVC -.->|注入 Service| CORE
```

**配置要点：**

| 配置项 | 文件 | 说明 |
|---|---|---|
| Root Context | `spring-context.xml` | Service、Mapper、事务、Druid 数据源 |
| Servlet Context | `spring-mvc.xml` | Controller、ViewResolver、拦截器、MultipartResolver |
| 编码过滤器 | `web.xml` | `CharacterEncodingFilter`（UTF-8，forceEncoding=true） |
| REST 方法 | `web.xml` | `HiddenHttpMethodFilter`（支持 PUT/DELETE 请求） |
| 文件上传 | `web.xml` + `spring-mvc.xml` | max-file-size=10MB，max-request-size=20MB |

## Druid 连接池配置

| 属性 | 值 | 说明 |
|---|---|---|
| `initialSize` | 5 | 初始化连接数 |
| `maxActive` | 20 | 最大活跃连接数 |
| `minIdle` | 5 | 最小空闲连接数 |
| `maxWait` | 3000ms | 获取连接最大等待时间 |
| `validationQuery` | `SELECT 1` | 连接有效性校验 |
| `testWhileIdle` | true | 空闲时检查连接 |
| `timeBetweenEvictionRunsMillis` | 60000 | 60 秒执行一次驱逐检查 |
| `minEvictableIdleTimeMillis` | 300000 | 空闲超过 5 分钟被驱逐 |

## 拦截器详解

### LoginInterceptor（登录拦截器）

拦截 `/**` 所有路径，采用 **白名单** 放行策略：

| 白名单规则 | 说明 |
|---|---|
| `/`、`/index`、`/index.jsp` | 首页 |
| `/user/toLogin`、`/user/login`、`/user/toRegister`、`/user/register`、`/user/verifyCode` | 登录/注册/验证码 |
| `/product/list`、`/product/detail` | 商品浏览（无需登录） |
| 后缀 `.css` `.js` `.png` `.jpg` `.gif` `.ico` `.svg` `.woff` `.woff2` `.ttf` | 静态资源 |

白名单之外的路径，若 Session 中无 `user` 属性，则重定向到登录页。

### AdminInterceptor（管理员拦截器）

仅拦截 `/admin/**`，在 LoginInterceptor 之后执行。要求 `session.user.role == 1`，否则跳转首页。

### 拦截器链流程

```mermaid
flowchart LR
    REQ[请求] --> L[LoginInterceptor]
    L -->|白名单| P[放行]
    L -->|有 Session| A{路径匹配<br/>/admin/** ?}
    L -->|无 Session| LOGIN[跳转登录页]
    A -->|否| P
    A -->|是| ADM[AdminInterceptor]
    ADM -->|role=1| P
    ADM -->|role≠1| HOME[跳转首页]
    P --> CTL[Controller 处理]
```

## 控制台看板

后台 Dashboard（`/admin/dashboard`）提供 **12 项** 数据统计：

| 指标 | 查询方法 | 说明 |
|---|---|---|
| 今日销售额 | `getSalesByDate` | 当日已支付/已发货/已完成订单金额之和 |
| 今日订单数 | `getOrderCountByDate` | 当日订单总量 |
| 今日新增用户 | `getNewUserCountByDate` | 当日注册的普通用户数 |
| 低库存商品 | `getLowStockProductCount` | 库存低于阈值的在售商品数 |
| 7 日销售趋势 | `getWeeklySales` | 近 7 天每日销售额折线图数据 |
| 分类占比 | `getCategoryDistribution` | 各分类商品数量及百分比饼图数据 |
| 近期订单 | `getRecentOrders` | 最新 N 条订单（含用户名、商品数） |
| 热销商品 TOP10 | `getTopProducts` | 按销量降序排列的热门商品 |
| 总商品数 | `getTotalProducts` | 在售商品总数 |
| 总用户数 | `getTotalUsers` | 普通用户总数 |
| 总订单数 | `getTotalOrders` | 历史订单总数 |
| 总销售额 | `getTotalRevenue` | 已支付/已发货/已完成订单总额 |

## 核心功能实现要点

### 验证码

用户登录时需要输入图形验证码。验证码由 `VerifyCodeUtils` 生成 4 位随机字符图片，通过 `/user/verifyCode` 接口以 PNG 流返回。验证码文本存入 `HttpSession` 的 `verifyCode` 属性，登录时比对。

### 密码加密

用户密码以 MD5 散列值存入数据库，登录验证时对输入密码进行 MD5 后与数据库比对。注册/修改密码时同样进行 MD5 加密后存储。

### 订单号生成

创建订单时自动生成唯一订单号，格式为时间戳 + 随机数组合，通过数据库 UNIQUE 约束确保唯一性。

### 分页实现

使用泛型工具类 `PageBean<T>` 封装分页数据（当前页、每页条数、总记录数、总页数、数据列表）。Controller 层接收 `currentPage` / `pageSize` 参数，Mapper 层执行 `LIMIT` 分页查询和 `COUNT` 总数查询。

### 文件上传（头像）

- 接口：`POST /user/uploadAvatar`
- 校验：仅允许 `image/*` 类型，文件上限 2MB
- 存储：UUID 重命名后保存到运行目录 `/avatar`，并尝试同步到源码目录
- 解析器：`StandardServletMultipartResolver`（Servlet 6.0 标准 API）

## 静态资源目录

| 目录 | 内容 | 数量 |
|---|---|---|
| `/logo/` | 项目 Logo（Rabbit.svg 等） | 2 个 SVG |
| `/img/` | 图标资源（分类图标、支付图标、搜索图标等） | 14 个文件 |
| `/lb/` | 首页轮播图 Banner | 4 张 JPG |
| `/product/` | 商品图片（按分类分目录存放） | 36 张 PNG |
| `/avatar/` | 用户上传的头像文件 | 运行时动态生成 |
| `/css/` | 后台管理端样式（admin-common.css，约 900 行） | 1 个 CSS |

## 日志配置

使用 Logback，定义了两个 Appender：

| Appender | 类型 | 输出位置 |
|---|---|---|
| `CONSOLE` | ConsoleAppender | 控制台（stdout） |
| `FILE` | RollingFileAppender | `logs/shop.log`，按天滚动，保留 30 天 |

日志级别：`com.shop.mapper` 为 **DEBUG**（输出完整 SQL），框架层为 INFO，根 Logger 为 INFO。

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
- `shop_db` 数据库是否已成功导入

## 项目定位

本项目主要用于学习与演示，不包含生产级安全加固（如完整权限系统、限流、审计、分布式事务等）。如计划用于生产，请先补齐安全和工程化能力后再上线。
