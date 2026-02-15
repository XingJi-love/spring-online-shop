package com.shop.controller.admin;

import com.shop.domain.Category;
import com.shop.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 后台分类管理Controller
 */
@Controller
@RequestMapping("/admin/category")
public class AdminCategoryController {
    
    @Autowired
    private CategoryService categoryService;
    
    /**
     * 分类管理列表
     */
    @GetMapping("/list")
    public String list(Model model) {
        List<Category> categories = categoryService.findAll();
        model.addAttribute("categories", categories);
        return "admin/categoryManageList";
    }
    
    /**
     * 跳转到添加分类页面
     */
    @GetMapping("/toAdd")
    public String toAdd() {
        return "admin/categoryAdd";
    }
    
    /**
     * 添加分类
     */
    @PostMapping("/add")
    @ResponseBody
    public Map<String, Object> add(@RequestBody Category category) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = categoryService.addCategory(category);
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
     * 跳转到编辑分类页面
     */
    @GetMapping("/toEdit/{id}")
    public String toEdit(@PathVariable Integer id, Model model) {
        Category category = categoryService.findById(id);
        model.addAttribute("category", category);
        return "admin/categoryEdit";
    }
    
    /**
     * 更新分类
     */
    @PostMapping("/update")
    @ResponseBody
    public Map<String, Object> update(@RequestBody Category category) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = categoryService.updateCategory(category);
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
     * 删除分类
     */
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> delete(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        
        boolean success = categoryService.deleteCategory(id);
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
