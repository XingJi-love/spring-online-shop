package com.shop.controller;

import com.shop.domain.Order;
import com.shop.domain.PageBean;
import com.shop.domain.User;
import com.shop.service.CartService;
import com.shop.service.OrderService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.Map;

/**
 * 订单Controller
 */
@Controller
@RequestMapping("/order")
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    @Autowired
    private CartService cartService;
    
    /**
     * 跳转到创建订单页面
     */
    @GetMapping("/toCreate")
    public String toCreate(@RequestParam(required = false) String cartIds,
                          HttpSession session, 
                          Model model) {
        System.out.println("========== OrderController.toCreate() 被调用 ==========");
        System.out.println("cartIds: " + cartIds);
        
        User user = (User) session.getAttribute("user");
        
        if (cartIds != null && !cartIds.isEmpty()) {
            // 如果传入了cartIds，只显示选中的商品
            String[] ids = cartIds.split(",");
            java.util.List<com.shop.domain.Cart> selectedCarts = new java.util.ArrayList<>();
            
            for (String id : ids) {
                com.shop.domain.Cart cart = cartService.findById(Integer.parseInt(id.trim()));
                if (cart != null) {
                    selectedCarts.add(cart);
                }
            }
            model.addAttribute("cartList", selectedCarts);
            System.out.println("选中的商品数量: " + selectedCarts.size());
        } else {
            // 否则显示所有购物车商品
            model.addAttribute("cartList", cartService.findByUserId(user.getId()));
        }
        
        return "orderCreate";
    }
    
    /**
     * 创建订单
     */
    @PostMapping("/create")
    @ResponseBody
    public Map<String, Object> create(@RequestBody Order order, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        User user = (User) session.getAttribute("user");
        boolean success = orderService.createOrder(order, user.getId());
        
        if (success) {
            result.put("success", true);
            result.put("message", "订单创建成功！");
        } else {
            result.put("success", false);
            result.put("message", "订单创建失败！");
        }
        
        return result;
    }
    
    /**
     * 订单列表
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int page,
                      @RequestParam(defaultValue = "10") int pageSize,
                      @RequestParam(required = false) Integer status,
                      HttpSession session,
                      Model model) {
        System.out.println("========== OrderController.list() 被调用 ==========");
        System.out.println("page: " + page + ", pageSize: " + pageSize + ", status: " + status);
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/toLogin";
        }
        
        System.out.println("用户ID: " + user.getId());
        
        PageBean<Order> pageBean;
        if (status != null) {
            // 按状态查询
            pageBean = orderService.findByUserIdAndStatusAndPage(
                user.getId(), status, page, pageSize);
        } else {
            // 查询所有订单
            pageBean = orderService.findByUserIdAndPage(
                user.getId(), page, pageSize);
        }
        
        System.out.println("订单总数: " + pageBean.getTotalCount());
        System.out.println("订单列表大小: " + (pageBean.getList() != null ? pageBean.getList().size() : 0));
        
        model.addAttribute("pageBean", pageBean);
        model.addAttribute("currentStatus", status);
        
        return "orderList";
    }
    
    /**
     * 订单详情
     */
    @GetMapping("/detail")
    public String detail(@RequestParam Integer id, Model model, HttpSession session) {
        System.out.println("========== OrderController.detail() 被调用 ==========");
        System.out.println("订单ID: " + id);
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/toLogin";
        }
        
        Order order = orderService.findById(id);
        
        if (order == null) {
            System.out.println("订单不存在");
            model.addAttribute("error", "订单不存在");
            return "redirect:/order/list";
        }
        
        // 验证订单是否属于当前用户
        if (!order.getUserId().equals(user.getId())) {
            System.out.println("无权查看此订单");
            model.addAttribute("error", "无权查看此订单");
            return "redirect:/order/list";
        }
        
        System.out.println("订单详情: " + order.getOrderNo());
        System.out.println("订单项数量: " + (order.getOrderItems() != null ? order.getOrderItems().size() : 0));
        
        model.addAttribute("order", order);
        return "orderDetail";
    }
    
    /**
     * 取消订单
     */
    @PostMapping("/cancel")
    @ResponseBody
    public Map<String, Object> cancel(@RequestParam Integer id) {
        System.out.println("========== OrderController.cancel() 被调用 ==========");
        System.out.println("订单ID: " + id);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            boolean success = orderService.updateStatus(id, 4); // 4-已取消
            if (success) {
                result.put("success", true);
                result.put("message", "订单已取消！");
            } else {
                result.put("success", false);
                result.put("message", "取消失败！");
            }
        } catch (Exception e) {
            System.err.println("取消订单异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "取消失败：" + e.getMessage());
        }
        
        return result;
    }
    
    /**
     * 支付订单
     */
    @PostMapping("/pay")
    @ResponseBody
    public Map<String, Object> pay(@RequestParam Integer id) {
        System.out.println("========== OrderController.pay() 被调用 ==========");
        System.out.println("订单ID: " + id);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 更新订单状态为待发货（1）
            boolean success = orderService.updateStatus(id, 1);
            System.out.println("支付结果: " + success);
            
            if (success) {
                result.put("success", true);
                result.put("message", "支付成功！");
            } else {
                result.put("success", false);
                result.put("message", "支付失败！");
            }
        } catch (Exception e) {
            System.err.println("支付订单异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "支付失败：" + e.getMessage());
        }
        
        return result;
    }
    
    /**
     * 确认收货
     */
    @PostMapping("/confirm")
    @ResponseBody
    public Map<String, Object> confirmReceipt(@RequestParam Integer id) {
        System.out.println("========== OrderController.confirmReceipt() 被调用 ==========");
        System.out.println("订单ID: " + id);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 更新订单状态为已完成（3）
            boolean success = orderService.updateStatus(id, 3);
            System.out.println("确认收货结果: " + success);
            
            if (success) {
                result.put("success", true);
                result.put("message", "确认收货成功！");
            } else {
                result.put("success", false);
                result.put("message", "操作失败！");
            }
        } catch (Exception e) {
            System.err.println("确认收货异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "操作失败：" + e.getMessage());
        }
        
        return result;
    }
    
    /**
     * 删除订单
     */
    @PostMapping("/delete")
    @ResponseBody
    public Map<String, Object> delete(@RequestParam Integer id) {
        System.out.println("========== OrderController.delete() 被调用 ==========");
        System.out.println("订单ID: " + id);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            boolean success = orderService.deleteById(id);
            if (success) {
                result.put("success", true);
                result.put("message", "订单已删除！");
            } else {
                result.put("success", false);
                result.put("message", "删除失败！");
            }
        } catch (Exception e) {
            System.err.println("删除订单异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "删除失败：" + e.getMessage());
        }
        
        return result;
    }
    
    /**
     * 获取订单统计
     */
    @GetMapping("/stats")
    @ResponseBody
    public Map<String, Object> getOrderStats(HttpSession session) {
        System.out.println("========== OrderController.getOrderStats() 被调用 ==========");
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                result.put("success", false);
                result.put("message", "未登录");
                return result;
            }
            
            // 统计各状态订单数量
            int pendingPayment = orderService.countByUserIdAndStatus(user.getId(), 0);
            int pendingShip = orderService.countByUserIdAndStatus(user.getId(), 1);
            int pendingReceive = orderService.countByUserIdAndStatus(user.getId(), 2);
            int completed = orderService.countByUserIdAndStatus(user.getId(), 3);
            
            result.put("success", true);
            result.put("pendingPayment", pendingPayment);
            result.put("pendingShip", pendingShip);
            result.put("pendingReceive", pendingReceive);
            result.put("completed", completed);
            
            System.out.println("待付款: " + pendingPayment + ", 待发货: " + pendingShip + 
                             ", 待收货: " + pendingReceive + ", 已完成: " + completed);
        } catch (Exception e) {
            System.err.println("获取订单统计异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "获取统计失败：" + e.getMessage());
        }
        
        return result;
    }
    
    /**
     * 获取近期订单
     */
    @GetMapping("/recent")
    @ResponseBody
    public Map<String, Object> getRecentOrders(@RequestParam(defaultValue = "2") int limit,
                                               HttpSession session) {
        System.out.println("========== OrderController.getRecentOrders() 被调用 ==========");
        System.out.println("limit: " + limit);
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                result.put("success", false);
                result.put("message", "未登录");
                return result;
            }
            
            // 获取最近的订单
            java.util.List<Order> orders = orderService.findRecentOrders(user.getId(), limit);
            
            result.put("success", true);
            result.put("orders", orders);
            
            System.out.println("近期订单数量: " + (orders != null ? orders.size() : 0));
        } catch (Exception e) {
            System.err.println("获取近期订单异常: " + e.getMessage());
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "获取订单失败：" + e.getMessage());
        }
        
        return result;
    }
}
