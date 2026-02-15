package com.shop.controller;

import com.shop.domain.Category;
import com.shop.domain.Product;
import com.shop.service.CategoryService;
import com.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

/**
 * 首页Controller
 */
@Controller
public class IndexController {
    
    @Autowired
    private CategoryService categoryService;
    
    @Autowired
    private ProductService productService;
    
    /**
     * 首页
     */
    @GetMapping({"/", "/index"})
    public String index(Model model) {
        // 查询所有分类
        List<Category> categoryList = categoryService.findEnabled();
        model.addAttribute("categoryList", categoryList);
        
        // 查询推荐商品（可以根据销量或其他条件）
        List<Product> productList = productService.findAll();
        model.addAttribute("productList", productList);
        
        return "index";
    }
}
