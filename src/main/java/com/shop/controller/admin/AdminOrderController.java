package com.shop.controller.admin;

import com.shop.domain.Order;
import com.shop.domain.PageBean;
import com.shop.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 后台订单管理Controller
 */
@Controller
@RequestMapping("/admin/order")
public class AdminOrderController {
    
    @Autowired
    private OrderService orderService;
    
    /**
     * 订单管理列表
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int page,
                      @RequestParam(defaultValue = "10") int pageSize,
                      Model model) {
        
        PageBean<Order> pageBean = orderService.findByPage(page, pageSize);
        model.addAttribute("pageBean", pageBean);
        
        return "admin/orderManageList";
    }
    
    /**
     * 订单详情
     */
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        Order order = orderService.findById(id);
        model.addAttribute("order", order);
        return "admin/orderDetail";
    }
    
    /**
     * 更新订单状态
     */
    @PostMapping("/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Integer id,
                                           @RequestParam Integer status) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = orderService.updateStatus(id, status);
        if (success) {
            result.put("success", true);
            result.put("message", "状态更新成功！");
        } else {
            result.put("success", false);
            result.put("message", "状态更新失败！");
        }
        
        return result;
    }
    
    /**
     * 删除订单
     */
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> delete(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = orderService.deleteOrder(id);
        if (success) {
            result.put("success", true);
            result.put("message", "删除成功！");
        } else {
            result.put("success", false);
            result.put("message", "删除失败！");
        }
        
        return result;
    }
}
