package com.shop.service.impl;

import com.shop.domain.PageBean;
import com.shop.domain.Product;
import com.shop.mapper.ProductMapper;
import com.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 商品Service实现类
 */
@Service
@Transactional
public class ProductServiceImpl implements ProductService {
    
    @Autowired
    private ProductMapper productMapper;
    
    @Override
    public Product findById(Integer id) {
        return productMapper.findById(id);
    }
    
    @Override
    public boolean addProduct(Product product) {
        // 设置默认值
        if (product.getStatus() == null) {
            product.setStatus(1); // 默认上架
        }
        if (product.getSales() == null) {
            product.setSales(0); // 默认销量为0
        }
        return productMapper.insert(product) > 0;
    }
    
    @Override
    public boolean updateProduct(Product product) {
        return productMapper.update(product) > 0;
    }
    
    @Override
    public boolean deleteProduct(Integer id) {
        return productMapper.deleteById(id) > 0;
    }
    
    @Override
    public List<Product> findAll() {
        return productMapper.findAll();
    }
    
    @Override
    public List<Product> findByCategoryId(Integer categoryId) {
        return productMapper.findByCategoryId(categoryId);
    }
    
    @Override
    public PageBean<Product> findByPage(int currentPage, int pageSize, Integer categoryId, String name) {
        return findByPage(currentPage, pageSize, categoryId, name, null, null, null);
    }
    
    @Override
    public PageBean<Product> findByPage(int currentPage, int pageSize, Integer categoryId, String name, 
                                       Double minPrice, Double maxPrice, String sort) {
        PageBean<Product> pageBean = new PageBean<>();
        pageBean.setCurrentPage(currentPage);
        pageBean.setPageSize(pageSize);
        
        // 查询总记录数
        int totalCount = productMapper.countByCondition(categoryId, name, minPrice, maxPrice);
        pageBean.setTotalCount(totalCount);
        
        // 计算总页数
        int totalPage = (totalCount + pageSize - 1) / pageSize;
        pageBean.setTotalPage(totalPage);
        
        // 查询当前页数据
        int start = (currentPage - 1) * pageSize;
        List<Product> list = productMapper.findByCondition(categoryId, name, minPrice, maxPrice, sort, start, pageSize);
        pageBean.setList(list);
        
        return pageBean;
    }
    
    @Override
    public boolean updateStatus(Integer id, Integer status) {
        return productMapper.updateStatus(id, status) > 0;
    }
    
    @Override
    public boolean updateStockAndSales(Integer id, Integer quantity) {
        // 更新库存
        productMapper.updateStock(id, quantity);
        // 更新销量
        productMapper.updateSales(id, quantity);
        return true;
    }
}
