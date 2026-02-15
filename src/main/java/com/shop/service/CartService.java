package com.shop.service;

import com.shop.domain.Cart;

import java.util.List;

/**
 * 购物车Service接口
 */
public interface CartService {
    
    /**
     * 根据ID查询购物车
     */
    Cart findById(Integer id);
    
    /**
     * 添加商品到购物车
     */
    boolean addToCart(Integer userId, Integer productId, Integer quantity);
    
    /**
     * 根据用户ID查询购物车列表
     */
    List<Cart> findByUserId(Integer userId);
    
    /**
     * 更新购物车商品数量
     */
    boolean updateQuantity(Integer id, Integer quantity);
    
    /**
     * 删除购物车商品
     */
    boolean deleteCart(Integer id);
    
    /**
     * 清空用户购物车
     */
    boolean clearCart(Integer userId);
}
