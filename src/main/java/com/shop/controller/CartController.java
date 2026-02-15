package com.shop.controller;

import com.shop.domain.Cart;
import com.shop.domain.User;
import com.shop.service.CartService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 购物车Controller
 */
@Controller
@RequestMapping("/cart")
public class CartController {
    
    @Autowired
    private CartService cartService;
    
    /**
     * 添加商品到购物车
     */
    @PostMapping("/add")
    @ResponseBody
    public Map<String, Object> add(@RequestBody Map<String, Object> params,
                                   HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
            result.put("success", false);
            result.put("message", "请先登录！");
            return result;
        }
        
        Integer productId = (Integer) params.get("productId");
        Integer quantity = params.get("quantity") != null ? (Integer) params.get("quantity") : 1;
        
        boolean success = cartService.addToCart(user.getId(), productId, quantity);
        if (success) {
            result.put("success", true);
            result.put("message", "添加成功！");
        } else {
            result.put("success", false);
            result.put("message", "添加失败！");
        }
        
        return result;
    }
    
    /**
     * 查看购物车
     */
    @GetMapping("/list")
    public String list(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        
        List<Cart> cartList = cartService.findByUserId(user.getId());
        model.addAttribute("cartList", cartList);
        
        // 计算总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        for (Cart cart : cartList) {
            BigDecimal subtotal = cart.getProductPrice()
                .multiply(new BigDecimal(cart.getQuantity()));
            totalAmount = totalAmount.add(subtotal);
        }
        model.addAttribute("totalAmount", totalAmount);
        
        return "cart";
    }
    
    /**
     * 更新购物车商品数量
     */
    @PostMapping("/update")
    @ResponseBody
    public Map<String, Object> update(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        
        Integer id = (Integer) params.get("id");
        Integer quantity = (Integer) params.get("quantity");
        
        boolean success = cartService.updateQuantity(id, quantity);
        if (success) {
            result.put("success", true);
            result.put("message", "更新成功！");
        } else {
            result.put("success", false);
            result.put("message", "更新失败！");
        }
        
        return result;
    }
    
    /**
     * 删除购物车商品
     */
    @PostMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> delete(@PathVariable Integer id) {
        System.out.println("========== CartController.delete() 被调用 ==========");
        System.out.println("删除购物车项 ID: " + id);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            boolean success = cartService.deleteCart(id);
            System.out.println("删除结果: " + success);
            
            if (success) {
                result.put("success", true);
                result.put("message", "删除成功！");
            } else {
                result.put("success", false);
                result.put("message", "删除失败！");
            }
        } catch (Exception e) {
            System.err.println("删除购物车项异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "删除失败：" + e.getMessage());
        }
        
        System.out.println("返回结果: " + result);
        return result;
    }
    
    /**
     * 批量删除购物车商品
     */
    @PostMapping("/deleteBatch")
    @ResponseBody
    public Map<String, Object> deleteBatch(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        
        @SuppressWarnings("unchecked")
        List<String> ids = (List<String>) params.get("ids");
        
        boolean success = true;
        for (String id : ids) {
            if (!cartService.deleteCart(Integer.parseInt(id))) {
                success = false;
                break;
            }
        }
        
        if (success) {
            result.put("success", true);
            result.put("message", "删除成功！");
        } else {
            result.put("success", false);
            result.put("message", "删除失败！");
        }
        
        return result;
    }
    
    /**
     * 清空购物车
     */
    @DeleteMapping("/clear")
    @ResponseBody
    public Map<String, Object> clear(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        User user = (User) session.getAttribute("user");
        boolean success = cartService.clearCart(user.getId());
        
        if (success) {
            result.put("success", true);
            result.put("message", "清空成功！");
        } else {
            result.put("success", false);
            result.put("message", "清空失败！");
        }
        
        return result;
    }
    
    /**
     * 获取购物车商品数量
     */
    @GetMapping("/count")
    @ResponseBody
    public Map<String, Object> count(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
            result.put("count", 0);
            return result;
        }
        
        List<Cart> cartList = cartService.findByUserId(user.getId());
        result.put("count", cartList.size());
        
        return result;
    }
}
