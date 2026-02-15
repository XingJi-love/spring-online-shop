package com.shop.service;

import com.shop.domain.PageBean;
import com.shop.domain.User;

/**
 * 用户Service接口
 */
public interface UserService {
    
    /**
     * 用户登录
     */
    User login(String username, String password);
    
    /**
     * 用户注册
     */
    boolean register(User user);
    
    /**
     * 根据用户名查询用户
     */
    User findByUsername(String username);
    
    /**
     * 根据ID查询用户
     */
    User findById(Integer id);
    
    /**
     * 更新用户信息
     */
    boolean updateUser(User user);
    
    /**
     * 修改密码
     */
    boolean updatePassword(Integer id, String oldPassword, String newPassword);
    
    /**
     * 分页查询用户
     */
    PageBean<User> findByPage(int currentPage, int pageSize);
    
    /**
     * 更新用户状态
     */
    boolean updateStatus(Integer id, Integer status);
    
    /**
     * 删除用户
     */
    boolean deleteUser(Integer id);
}
