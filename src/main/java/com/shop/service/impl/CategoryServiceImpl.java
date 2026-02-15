package com.shop.service.impl;

import com.shop.domain.Category;
import com.shop.mapper.CategoryMapper;
import com.shop.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 分类Service实现类
 */
@Service
@Transactional
public class CategoryServiceImpl implements CategoryService {
    
    @Autowired
    private CategoryMapper categoryMapper;
    
    @Override
    public Category findById(Integer id) {
        return categoryMapper.findById(id);
    }
    
    @Override
    public boolean addCategory(Category category) {
        if (category.getStatus() == null) {
            category.setStatus(1);
        }
        if (category.getSortOrder() == null) {
            category.setSortOrder(0);
        }
        return categoryMapper.insert(category) > 0;
    }
    
    @Override
    public boolean updateCategory(Category category) {
        return categoryMapper.update(category) > 0;
    }
    
    @Override
    public boolean deleteCategory(Integer id) {
        return categoryMapper.deleteById(id) > 0;
    }
    
    @Override
    public List<Category> findAll() {
        return categoryMapper.findAll();
    }
    
    @Override
    public List<Category> findEnabled() {
        return categoryMapper.findEnabled();
    }
}
