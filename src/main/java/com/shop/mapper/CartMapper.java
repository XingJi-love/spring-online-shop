package com.shop.mapper;

import com.shop.domain.Cart;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 购物车Mapper接口
 */
public interface CartMapper {
    
    /**
     * 根据ID查询购物车
     */
    Cart findById(@Param("id") Integer id);
    
    /**
     * 根据用户ID和商品ID查询购物车
     */
    Cart findByUserIdAndProductId(@Param("userId") Integer userId, 
                                  @Param("productId") Integer productId);
    
    /**
     * 添加购物车
     */
    int insert(Cart cart);
    
    /**
     * 更新购物车
     */
    int update(Cart cart);
    
    /**
     * 删除购物车
     */
    int deleteById(@Param("id") Integer id);
    
    /**
     * 根据用户ID查询购物车列表
     */
    List<Cart> findByUserId(@Param("userId") Integer userId);
    
    /**
     * 根据用户ID清空购物车
     */
    int deleteByUserId(@Param("userId") Integer userId);
    
    /**
     * 更新购物车商品数量
     */
    int updateQuantity(@Param("id") Integer id, @Param("quantity") Integer quantity);
}
