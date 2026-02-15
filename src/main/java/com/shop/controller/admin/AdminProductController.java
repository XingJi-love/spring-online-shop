package com.shop.controller.admin;

import com.shop.domain.Category;
import com.shop.domain.PageBean;
import com.shop.domain.Product;
import com.shop.service.CategoryService;
import com.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 后台商品管理Controller
 */
@Controller
@RequestMapping("/admin/product")
public class AdminProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    /**
     * 商品管理列表
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int pageSize,
            @RequestParam(required = false) Integer categoryId,
            @RequestParam(required = false) String name,
            Model model) {

        PageBean<Product> pageBean = productService.findByPage(page, pageSize, categoryId, name);
        model.addAttribute("pageBean", pageBean);

        List<Category> categories = categoryService.findAll();
        model.addAttribute("categories", categories);

        model.addAttribute("categoryId", categoryId);
        model.addAttribute("name", name);

        return "admin/productManageList";
    }

    /**
     * 跳转到添加商品页面
     */
    @GetMapping("/toAdd")
    public String toAdd(Model model) {
        List<Category> categories = categoryService.findAll();
        model.addAttribute("categories", categories);
        return "admin/productAdd";
    }

    /**
     * 添加商品
     */
    @PostMapping("/add")
    @ResponseBody
    public Map<String, Object> add(@RequestBody Product product) {
        Map<String, Object> result = new HashMap<>();

        boolean success = productService.addProduct(product);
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
     * 跳转到编辑商品页面
     */
    @GetMapping("/toEdit/{id}")
    public String toEdit(@PathVariable Integer id, Model model) {
        Product product = productService.findById(id);
        model.addAttribute("product", product);

        List<Category> categories = categoryService.findAll();
        model.addAttribute("categories", categories);

        return "admin/productEdit";
    }

    /**
     * 更新商品
     */
    @PostMapping("/update")
    @ResponseBody
    public Map<String, Object> update(@RequestBody Product product) {
        Map<String, Object> result = new HashMap<>();

        boolean success = productService.updateProduct(product);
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
     * 删除商品
     */
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> delete(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();

        boolean success = productService.deleteProduct(id);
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
     * 更新商品状态
     */
    @PostMapping("/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Integer id,
            @RequestParam Integer status) {
        Map<String, Object> result = new HashMap<>();

        boolean success = productService.updateStatus(id, status);
        if (success) {
            result.put("success", true);
            result.put("message", "状态更新成功！");
        } else {
            result.put("success", false);
            result.put("message", "状态更新失败！");
        }

        return result;
    }
}
