package com.shop.controller;

import com.shop.domain.Category;
import com.shop.domain.PageBean;
import com.shop.domain.Product;
import com.shop.service.CategoryService;
import com.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 商品Controller
 */
@Controller
@RequestMapping("/product")
public class ProductController {
    
    @Autowired
    private ProductService productService;
    
    @Autowired
    private CategoryService categoryService;
    
    /**
     * 商品列表（分页）
     */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") int currentPage,
                      @RequestParam(defaultValue = "10") int pageSize,
                      @RequestParam(required = false) Integer categoryId,
                      @RequestParam(required = false) String name,
                      @RequestParam(required = false) Double minPrice,
                      @RequestParam(required = false) Double maxPrice,
                      @RequestParam(required = false) String sort,
                      Model model) {
        
        System.out.println("========== ProductController.list() 被调用 ==========");
        System.out.println("currentPage: " + currentPage + ", pageSize: " + pageSize);
        System.out.println("categoryId: " + categoryId + ", name: " + name);
        System.out.println("minPrice: " + minPrice + ", maxPrice: " + maxPrice + ", sort: " + sort);
        
        // 查询商品分页数据
        PageBean<Product> pageBean = productService.findByPage(currentPage, pageSize, categoryId, name, minPrice, maxPrice, sort);
        System.out.println("查询到商品数量: " + (pageBean.getList() != null ? pageBean.getList().size() : 0));
        model.addAttribute("pageBean", pageBean);
        
        // 查询所有分类
        List<Category> categories = categoryService.findEnabled();
        System.out.println("查询到分类数量: " + (categories != null ? categories.size() : 0));
        model.addAttribute("categories", categories);
        
        // 保存查询条件
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("name", name);
        model.addAttribute("minPrice", minPrice);
        model.addAttribute("maxPrice", maxPrice);
        model.addAttribute("sort", sort);
        
        System.out.println("返回视图: productList");
        return "productList";
    }
    
    /**
     * 商品详情
     */
    @GetMapping("/detail")
    public String detail(@RequestParam Integer id, Model model) {
        Product product = productService.findById(id);
        model.addAttribute("product", product);
        return "productDetail";
    }
}
