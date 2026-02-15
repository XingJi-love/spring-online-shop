package com.shop.mapper;

import com.shop.domain.Order;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * 控制台统计Mapper接口
 */
public interface DashboardMapper {
    
    /**
     * 获取指定日期的销售额
     */
    BigDecimal getSalesByDate(@Param("date") String date);
    
    /**
     * 获取指定日期的订单数
     */
    int getOrderCountByDate(@Param("date") String date);
    
    /**
     * 获取指定日期的新增会员数
     */
    int getNewUserCountByDate(@Param("date") String date);
    
    /**
     * 获取库存告急商品数量（库存小于指定值）
     */
    int getLowStockProductCount(@Param("threshold") int threshold);
    
    /**
     * 获取最近N天的销售数据
     */
    List<Map<String, Object>> getWeeklySales(@Param("days") int days);
    
    /**
     * 获取商品分类占比
     */
    List<Map<String, Object>> getCategoryDistribution();
    
    /**
     * 获取最新订单列表
     */
    List<Order> getRecentOrders(@Param("limit") int limit);
    
    /**
     * 获取热销商品列表
     */
    List<Map<String, Object>> getTopProducts(@Param("limit") int limit);
    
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
