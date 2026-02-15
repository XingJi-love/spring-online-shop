package com.shop.service.impl;

import com.shop.domain.PageBean;
import com.shop.domain.User;
import com.shop.mapper.UserMapper;
import com.shop.service.UserService;
import com.shop.utils.MD5Utils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 用户Service实现类
 */
@Service
@Transactional
public class UserServiceImpl implements UserService {
    
    @Autowired
    private UserMapper userMapper;
    
    @Override
    public User login(String username, String password) {
        return userMapper.findByUsernameAndPassword(username, password);
    }
    
    @Override
    public boolean register(User user) {
        // 检查用户名是否已存在
        User existUser = userMapper.findByUsername(user.getUsername());
        if (existUser != null) {
            return false;
        }
        
        // 设置默认值
        if (user.getRole() == null) {
            user.setRole(0); // 默认普通用户
        }
        if (user.getStatus() == null) {
            user.setStatus(1); // 默认启用
        }
        
        // 密码加密
        user.setPassword(MD5Utils.md5(user.getPassword()));
        
        return userMapper.insert(user) > 0;
    }
    
    @Override
    public User findByUsername(String username) {
        return userMapper.findByUsername(username);
    }
    
    @Override
    public User findById(Integer id) {
        return userMapper.findById(id);
    }
    
    @Override
    public boolean updateUser(User user) {
        return userMapper.update(user) > 0;
    }
    
    @Override
    public boolean updatePassword(Integer id, String oldPassword, String newPassword) {
        User user = userMapper.findById(id);
        if (user == null) {
            return false;
        }
        
        // 验证旧密码
        if (!user.getPassword().equals(MD5Utils.md5(oldPassword))) {
            return false;
        }
        
        // 更新密码
        user.setPassword(MD5Utils.md5(newPassword));
        return userMapper.update(user) > 0;
    }
    
    @Override
    public PageBean<User> findByPage(int currentPage, int pageSize) {
        PageBean<User> pageBean = new PageBean<>();
        pageBean.setCurrentPage(currentPage);
        pageBean.setPageSize(pageSize);
        
        // 查询总记录数
        int totalCount = userMapper.count();
        pageBean.setTotalCount(totalCount);
        
        // 计算总页数
        int totalPage = (totalCount + pageSize - 1) / pageSize;
        pageBean.setTotalPage(totalPage);
        
        // 查询当前页数据
        int start = (currentPage - 1) * pageSize;
        List<User> list = userMapper.findByPage(start, pageSize);
        pageBean.setList(list);
        
        return pageBean;
    }
    
    @Override
    public boolean updateStatus(Integer id, Integer status) {
        return userMapper.updateStatus(id, status) > 0;
    }
    
    @Override
    public boolean deleteUser(Integer id) {
        return userMapper.deleteById(id) > 0;
    }
}
