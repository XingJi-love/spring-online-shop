package com.shop.service;

import com.shop.domain.Category;

import java.util.List;

/**
 * 分类Service接口
 */
public interface CategoryService {
    
    /**
     * 根据ID查询分类
     */
    Category findById(Integer id);
    
    /**
     * 添加分类
     */
    boolean addCategory(Category category);
    
    /**
     * 更新分类
     */
    boolean updateCategory(Category category);
    
    /**
     * 删除分类
     */
    boolean deleteCategory(Integer id);
    
    /**
     * 查询所有分类
     */
    List<Category> findAll();
    
    /**
     * 查询启用的分类
     */
    List<Category> findEnabled();
}
