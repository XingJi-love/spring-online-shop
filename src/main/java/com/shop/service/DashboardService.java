package com.shop.service;

import com.shop.domain.Order;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * 控制台统计Service接口
 */
public interface DashboardService {
    
    /**
     * 获取今日销售额
     */
    BigDecimal getTodaySales();
    
    /**
     * 获取今日订单数
     */
    int getTodayOrderCount();
    
    /**
     * 获取今日新增会员数
     */
    int getTodayNewUserCount();
    
    /**
     * 获取库存告急商品数量（库存小于10）
     */
    int getLowStockProductCount();
    
    /**
     * 获取最近N天销售数据
     * @param days 天数
     */
    List<Map<String, Object>> getWeeklySales(int days);
    
    /**
     * 获取商品分类占比
     */
    List<Map<String, Object>> getCategoryDistribution();
    
    /**
     * 获取最新订单列表
     */
    List<Order> getRecentOrders(int limit);
    
    /**
     * 获取昨日销售额（用于计算增长率）
     */
    BigDecimal getYesterdaySales();
    
    /**
     * 获取昨日订单数（用于计算增长率）
     */
    int getYesterdayOrderCount();
    
    /**
     * 获取昨日新增会员数（用于计算增长率）
     */
    int getYesterdayNewUserCount();
    
    /**
     * 获取热销商品列表
     */
    List<Map<String, Object>> getTopProducts(int limit);
    
    /**
     * 获取总商品数
     */
    int getTotalProducts();
    
    /**
     * 获取总用户数
     */
    int getTotalUsers();
    
    /**
     * 获取总订单数
     */
    int getTotalOrders();
    
    /**
     * 获取总销售额
     */
    BigDecimal getTotalRevenue();
}
