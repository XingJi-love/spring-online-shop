package com.shop.service.impl;

import com.shop.domain.Cart;
import com.shop.mapper.CartMapper;
import com.shop.service.CartService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 购物车Service实现类
 */
@Service
@Transactional
public class CartServiceImpl implements CartService {
    
    @Autowired
    private CartMapper cartMapper;
    
    @Override
    public Cart findById(Integer id) {
        return cartMapper.findById(id);
    }
    
    @Override
    public boolean addToCart(Integer userId, Integer productId, Integer quantity) {
        // 检查购物车中是否已存在该商品
        Cart existCart = cartMapper.findByUserIdAndProductId(userId, productId);
        
        if (existCart != null) {
            // 已存在，更新数量
            existCart.setQuantity(existCart.getQuantity() + quantity);
            return cartMapper.update(existCart) > 0;
        } else {
            // 不存在，新增
            Cart cart = new Cart();
            cart.setUserId(userId);
            cart.setProductId(productId);
            cart.setQuantity(quantity);
            return cartMapper.insert(cart) > 0;
        }
    }
    
    @Override
    public List<Cart> findByUserId(Integer userId) {
        return cartMapper.findByUserId(userId);
    }
    
    @Override
    public boolean updateQuantity(Integer id, Integer quantity) {
        return cartMapper.updateQuantity(id, quantity) > 0;
    }
    
    @Override
    public boolean deleteCart(Integer id) {
        return cartMapper.deleteById(id) > 0;
    }
    
    @Override
    public boolean clearCart(Integer userId) {
        return cartMapper.deleteByUserId(userId) > 0;
    }
}
