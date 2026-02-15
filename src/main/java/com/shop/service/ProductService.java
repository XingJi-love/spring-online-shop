package com.shop.service;

import com.shop.domain.PageBean;
import com.shop.domain.Product;

import java.util.List;

/**
 * 商品Service接口
 */
public interface ProductService {
    
    /**
     * 根据ID查询商品
     */
    Product findById(Integer id);
    
    /**
     * 添加商品
     */
    boolean addProduct(Product product);
    
    /**
     * 更新商品
     */
    boolean updateProduct(Product product);
    
    /**
     * 删除商品
     */
    boolean deleteProduct(Integer id);
    
    /**
     * 查询所有商品
     */
    List<Product> findAll();
    
    /**
     * 根据分类ID查询商品
     */
    List<Product> findByCategoryId(Integer categoryId);
    
    /**
     * 分页查询商品
     */
    PageBean<Product> findByPage(int currentPage, int pageSize, Integer categoryId, String name);
    
    /**
     * 分页查询商品（带价格筛选和排序）
     */
    PageBean<Product> findByPage(int currentPage, int pageSize, Integer categoryId, String name, 
                                 Double minPrice, Double maxPrice, String sort);
    
    /**
     * 更新商品状态
     */
    boolean updateStatus(Integer id, Integer status);
    
    /**
     * 更新商品库存和销量
     */
    boolean updateStockAndSales(Integer id, Integer quantity);
}
