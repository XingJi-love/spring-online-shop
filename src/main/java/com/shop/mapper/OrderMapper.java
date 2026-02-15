package com.shop.mapper;

import com.shop.domain.Order;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单Mapper接口
 */
public interface OrderMapper {
    
    /**
     * 根据ID查询订单
     */
    Order findById(@Param("id") Integer id);
    
    /**
     * 根据订单号查询订单
     */
    Order findByOrderNo(@Param("orderNo") String orderNo);
    
    /**
     * 添加订单
     */
    int insert(Order order);
    
    /**
     * 更新订单
     */
    int update(Order order);
    
    /**
     * 删除订单
     */
    int deleteById(@Param("id") Integer id);
    
    /**
     * 根据用户ID查询订单
     */
    List<Order> findByUserId(@Param("userId") Integer userId);
    
    /**
     * 查询所有订单
     */
    List<Order> findAll();
    
    /**
     * 分页查询订单
     */
    List<Order> findByPage(@Param("start") int start, @Param("pageSize") int pageSize);
    
    /**
     * 根据用户ID分页查询订单
     */
    List<Order> findByUserIdAndPage(@Param("userId") Integer userId, 
                                    @Param("start") int start, 
                                    @Param("pageSize") int pageSize);
    
    /**
     * 查询订单总数
     */
    int count();
    
    /**
     * 根据用户ID查询订单总数
     */
    int countByUserId(@Param("userId") Integer userId);
    
    /**
     * 根据用户ID和状态查询订单总数
     */
    int countByUserIdAndStatus(@Param("userId") Integer userId, @Param("status") Integer status);
    
    /**
     * 根据用户ID和状态分页查询订单
     */
    List<Order> findByUserIdAndStatusAndPage(@Param("userId") Integer userId, 
                                             @Param("status") Integer status,
                                             @Param("start") int start, 
                                             @Param("pageSize") int pageSize);
    
    /**
     * 更新订单状态
     */
    int updateStatus(@Param("id") Integer id, @Param("status") Integer status);
    
    /**
     * 获取用户最近的订单
     */
    List<Order> findRecentOrders(@Param("userId") Integer userId, @Param("limit") int limit);
}
