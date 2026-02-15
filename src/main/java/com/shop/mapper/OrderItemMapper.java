package com.shop.mapper;

import com.shop.domain.OrderItem;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单详情Mapper接口
 */
public interface OrderItemMapper {
    
    /**
     * 根据ID查询订单详情
     */
    OrderItem findById(@Param("id") Integer id);
    
    /**
     * 添加订单详情
     */
    int insert(OrderItem orderItem);
    
    /**
     * 批量添加订单详情
     */
    int batchInsert(@Param("list") List<OrderItem> list);
    
    /**
     * 根据订单ID查询订单详情列表
     */
    List<OrderItem> findByOrderId(@Param("orderId") Integer orderId);
    
    /**
     * 删除订单详情
     */
    int deleteById(@Param("id") Integer id);
    
    /**
     * 根据订单ID删除订单详情
     */
    int deleteByOrderId(@Param("orderId") Integer orderId);
}
