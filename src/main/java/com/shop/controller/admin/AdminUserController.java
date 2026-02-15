package com.shop.controller.admin;

import com.shop.domain.PageBean;
import com.shop.domain.User;
import com.shop.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 后台用户管理Controller
 */
@Controller
@RequestMapping("/admin/user")
public class AdminUserController {
    
    @Autowired
    private UserService userService;
    
    /**
     * 用户管理列表
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int page,
                      @RequestParam(defaultValue = "10") int pageSize,
                      Model model) {
        
        PageBean<User> pageBean = userService.findByPage(page, pageSize);
        model.addAttribute("pageBean", pageBean);
        
        return "admin/userManageList";
    }
    
    /**
     * 更新用户状态
     */
    @PutMapping("/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Integer id,
                                           @RequestParam Integer status) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = userService.updateStatus(id, status);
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
     * 删除用户
     */
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> delete(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = userService.deleteUser(id);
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
