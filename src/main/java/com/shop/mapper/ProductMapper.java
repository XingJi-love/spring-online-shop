package com.shop.mapper;

import com.shop.domain.Product;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品Mapper接口
 */
public interface ProductMapper {
    
    /**
     * 根据ID查询商品
     */
    Product findById(@Param("id") Integer id);
    
    /**
     * 添加商品
     */
    int insert(Product product);
    
    /**
     * 更新商品
     */
    int update(Product product);
    
    /**
     * 删除商品
     */
    int deleteById(@Param("id") Integer id);
    
    /**
     * 查询所有商品
     */
    List<Product> findAll();
    
    /**
     * 根据分类ID查询商品
     */
    List<Product> findByCategoryId(@Param("categoryId") Integer categoryId);
    
    /**
     * 根据商品名称模糊查询
     */
    List<Product> findByName(@Param("name") String name);
    
    /**
     * 分页查询商品
     */
    List<Product> findByPage(@Param("start") int start, @Param("pageSize") int pageSize);
    
    /**
     * 条件分页查询商品
     */
    List<Product> findByCondition(@Param("categoryId") Integer categoryId, 
                                  @Param("name") String name, 
                                  @Param("start") int start, 
                                  @Param("pageSize") int pageSize);
    
    /**
     * 条件分页查询商品（带价格筛选和排序）
     */
    List<Product> findByCondition(@Param("categoryId") Integer categoryId, 
                                  @Param("name") String name,
                                  @Param("minPrice") Double minPrice,
                                  @Param("maxPrice") Double maxPrice,
                                  @Param("sort") String sort,
                                  @Param("start") int start, 
                                  @Param("pageSize") int pageSize);
    
    /**
     * 查询商品总数
     */
    int count();
    
    /**
     * 条件查询商品总数
     */
    int countByCondition(@Param("categoryId") Integer categoryId, 
                        @Param("name") String name);
    
    /**
     * 条件查询商品总数（带价格筛选）
     */
    int countByCondition(@Param("categoryId") Integer categoryId, 
                        @Param("name") String name,
                        @Param("minPrice") Double minPrice,
                        @Param("maxPrice") Double maxPrice);
    
    /**
     * 更新商品库存
     */
    int updateStock(@Param("id") Integer id, @Param("quantity") Integer quantity);
    
    /**
     * 更新商品销量
     */
    int updateSales(@Param("id") Integer id, @Param("quantity") Integer quantity);
    
    /**
     * 更新商品状态
     */
    int updateStatus(@Param("id") Integer id, @Param("status") Integer status);
}
