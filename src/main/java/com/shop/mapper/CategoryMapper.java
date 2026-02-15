package com.shop.mapper;

import com.shop.domain.Category;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 分类Mapper接口
 */
public interface CategoryMapper {
    
    /**
     * 根据ID查询分类
     */
    Category findById(@Param("id") Integer id);
    
    /**
     * 添加分类
     */
    int insert(Category category);
    
    /**
     * 更新分类
     */
    int update(Category category);
    
    /**
     * 删除分类
     */
    int deleteById(@Param("id") Integer id);
    
    /**
     * 查询所有分类
     */
    List<Category> findAll();
    
    /**
     * 查询启用的分类
     */
    List<Category> findEnabled();
    
    /**
     * 查询分类总数
     */
    int count();
}
