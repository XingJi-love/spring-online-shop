package com.shop.service;

import com.shop.domain.Order;
import com.shop.domain.PageBean;

import java.util.List;

/**
 * 订单Service接口
 */
public interface OrderService {
    
    /**
     * 创建订单
     */
    boolean createOrder(Order order, Integer userId);
    
    /**
     * 根据ID查询订单
     */
    Order findById(Integer id);
    
    /**
     * 根据订单号查询订单
     */
    Order findByOrderNo(String orderNo);
    
    /**
     * 根据用户ID查询订单列表
     */
    List<Order> findByUserId(Integer userId);
    
    /**
     * 分页查询订单
     */
    PageBean<Order> findByPage(int currentPage, int pageSize);
    
    /**
     * 根据用户ID分页查询订单
     */
    PageBean<Order> findByUserIdAndPage(Integer userId, int currentPage, int pageSize);
    
    /**
     * 根据用户ID和状态分页查询订单
     */
    PageBean<Order> findByUserIdAndStatusAndPage(Integer userId, Integer status, int currentPage, int pageSize);
    
    /**
     * 更新订单状态
     */
    boolean updateStatus(Integer id, Integer status);
    
    /**
     * 删除订单
     */
    boolean deleteOrder(Integer id);
    
    /**
     * 根据ID删除订单
     */
    boolean deleteById(Integer id);
    
    /**
     * 根据用户ID和状态统计订单数量
     */
    int countByUserIdAndStatus(Integer userId, Integer status);
    
    /**
     * 获取用户最近的订单
     */
    java.util.List<Order> findRecentOrders(Integer userId, int limit);
}
