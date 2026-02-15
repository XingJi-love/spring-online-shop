package com.shop.service.impl;

import com.shop.domain.Cart;
import com.shop.domain.Order;
import com.shop.domain.OrderItem;
import com.shop.domain.PageBean;
import com.shop.mapper.CartMapper;
import com.shop.mapper.OrderItemMapper;
import com.shop.mapper.OrderMapper;
import com.shop.mapper.ProductMapper;
import com.shop.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

/**
 * 订单Service实现类
 */
@Service
@Transactional
public class OrderServiceImpl implements OrderService {
    
    @Autowired
    private OrderMapper orderMapper;
    
    @Autowired
    private OrderItemMapper orderItemMapper;
    
    @Autowired
    private CartMapper cartMapper;
    
    @Autowired
    private ProductMapper productMapper;
    
    @Override
    public boolean createOrder(Order order, Integer userId) {
        // 1. 生成订单号
        String orderNo = generateOrderNo();
        order.setOrderNo(orderNo);
        order.setUserId(userId);
        order.setStatus(0); // 待支付
        
        // 2. 查询购物车商品
        List<Cart> cartList = cartMapper.findByUserId(userId);
        if (cartList == null || cartList.isEmpty()) {
            return false;
        }
        
        // 3. 计算订单总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        List<OrderItem> orderItems = new ArrayList<>();
        
        for (Cart cart : cartList) {
            OrderItem item = new OrderItem();
            item.setProductId(cart.getProductId());
            item.setProductName(cart.getProductName());
            item.setProductImage(cart.getProductImage());
            item.setPrice(cart.getProductPrice());
            item.setQuantity(cart.getQuantity());
            
            BigDecimal subtotal = cart.getProductPrice()
                .multiply(new BigDecimal(cart.getQuantity()));
            item.setSubtotal(subtotal);
            
            totalAmount = totalAmount.add(subtotal);
            orderItems.add(item);
        }
        
        order.setTotalAmount(totalAmount);
        
        // 4. 插入订单
        orderMapper.insert(order);
        
        // 5. 插入订单详情
        for (OrderItem item : orderItems) {
            item.setOrderId(order.getId());
        }
        orderItemMapper.batchInsert(orderItems);
        
        // 注意：库存和销量在支付成功时才更新，不在创建订单时更新
        
        // 6. 清空购物车
        cartMapper.deleteByUserId(userId);
        
        return true;
    }
    
    @Override
    public Order findById(Integer id) {
        Order order = orderMapper.findById(id);
        if (order != null) {
            // 查询订单详情
            List<OrderItem> items = orderItemMapper.findByOrderId(id);
            order.setOrderItems(items);
        }
        return order;
    }
    
    @Override
    public Order findByOrderNo(String orderNo) {
        Order order = orderMapper.findByOrderNo(orderNo);
        if (order != null) {
            List<OrderItem> items = orderItemMapper.findByOrderId(order.getId());
            order.setOrderItems(items);
        }
        return order;
    }
    
    @Override
    public List<Order> findByUserId(Integer userId) {
        return orderMapper.findByUserId(userId);
    }
    
    @Override
    public PageBean<Order> findByPage(int currentPage, int pageSize) {
        PageBean<Order> pageBean = new PageBean<>();
        pageBean.setCurrentPage(currentPage);
        pageBean.setPageSize(pageSize);
        
        int totalCount = orderMapper.count();
        pageBean.setTotalCount(totalCount);
        
        int totalPage = (totalCount + pageSize - 1) / pageSize;
        pageBean.setTotalPage(totalPage);
        
        int start = (currentPage - 1) * pageSize;
        List<Order> list = orderMapper.findByPage(start, pageSize);
        pageBean.setList(list);
        
        return pageBean;
    }
    
    @Override
    public PageBean<Order> findByUserIdAndPage(Integer userId, int currentPage, int pageSize) {
        System.out.println("========== OrderServiceImpl.findByUserIdAndPage() ==========");
        System.out.println("userId: " + userId + ", currentPage: " + currentPage + ", pageSize: " + pageSize);
        
        PageBean<Order> pageBean = new PageBean<>();
        pageBean.setCurrentPage(currentPage);
        pageBean.setPageSize(pageSize);
        
        int totalCount = orderMapper.countByUserId(userId);
        System.out.println("totalCount: " + totalCount);
        pageBean.setTotalCount(totalCount);
        
        int totalPage = (totalCount + pageSize - 1) / pageSize;
        pageBean.setTotalPage(totalPage);
        
        int start = (currentPage - 1) * pageSize;
        List<Order> list = orderMapper.findByUserIdAndPage(userId, start, pageSize);
        
        // 为每个订单加载订单项和商品信息
        if (list != null) {
            System.out.println("订单数量: " + list.size());
            for (Order order : list) {
                List<OrderItem> items = orderItemMapper.findByOrderId(order.getId());
                order.setOrderItems(items);
            }
        }
        
        pageBean.setList(list);
        
        return pageBean;
    }
    
    @Override
    public PageBean<Order> findByUserIdAndStatusAndPage(Integer userId, Integer status, int currentPage, int pageSize) {
        System.out.println("========== OrderServiceImpl.findByUserIdAndStatusAndPage() ==========");
        System.out.println("userId: " + userId + ", status: " + status + ", currentPage: " + currentPage + ", pageSize: " + pageSize);
        
        PageBean<Order> pageBean = new PageBean<>();
        pageBean.setCurrentPage(currentPage);
        pageBean.setPageSize(pageSize);
        
        int totalCount = orderMapper.countByUserIdAndStatus(userId, status);
        System.out.println("totalCount: " + totalCount);
        pageBean.setTotalCount(totalCount);
        
        int totalPage = (totalCount + pageSize - 1) / pageSize;
        pageBean.setTotalPage(totalPage);
        
        int start = (currentPage - 1) * pageSize;
        List<Order> list = orderMapper.findByUserIdAndStatusAndPage(userId, status, start, pageSize);
        
        // 为每个订单加载订单项和商品信息
        if (list != null) {
            System.out.println("订单数量: " + list.size());
            for (Order order : list) {
                List<OrderItem> items = orderItemMapper.findByOrderId(order.getId());
                order.setOrderItems(items);
            }
        }
        
        pageBean.setList(list);
        
        return pageBean;
    }
    
    @Override
    public boolean updateStatus(Integer id, Integer status) {
        System.out.println("========== OrderServiceImpl.updateStatus() ==========");
        System.out.println("订单ID: " + id + ", 新状态: " + status);
        
        try {
            // 如果是支付操作（状态从0变为1），需要更新库存和销量
            if (status == 1) {
                Order order = orderMapper.findById(id);
                System.out.println("查询到的订单: " + (order != null ? order.getOrderNo() : "null"));
                
                if (order != null && order.getStatus() == 0) {
                    System.out.println("订单状态为待支付，开始更新库存和销量");
                    // 获取订单项
                    List<OrderItem> items = orderItemMapper.findByOrderId(id);
                    System.out.println("订单项数量: " + (items != null ? items.size() : 0));
                    
                    // 更新每个商品的库存和销量
                    for (OrderItem item : items) {
                        System.out.println("更新商品 " + item.getProductId() + " 库存和销量，数量: " + item.getQuantity());
                        productMapper.updateStock(item.getProductId(), item.getQuantity());
                        productMapper.updateSales(item.getProductId(), item.getQuantity());
                    }
                } else if (order != null) {
                    System.out.println("订单当前状态: " + order.getStatus() + "，不是待支付状态");
                }
            }
            
            int result = orderMapper.updateStatus(id, status);
            System.out.println("更新订单状态结果: " + result);
            return result > 0;
        } catch (Exception e) {
            System.err.println("更新订单状态异常: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }
    
    @Override
    public boolean deleteOrder(Integer id) {
        // 先删除订单详情
        orderItemMapper.deleteByOrderId(id);
        // 再删除订单
        return orderMapper.deleteById(id) > 0;
    }
    
    @Override
    public boolean deleteById(Integer id) {
        return deleteOrder(id);
    }
    
    @Override
    public int countByUserIdAndStatus(Integer userId, Integer status) {
        return orderMapper.countByUserIdAndStatus(userId, status);
    }
    
    @Override
    public List<Order> findRecentOrders(Integer userId, int limit) {
        List<Order> orders = orderMapper.findRecentOrders(userId, limit);
        // 为每个订单加载订单项
        if (orders != null) {
            for (Order order : orders) {
                List<OrderItem> items = orderItemMapper.findByOrderId(order.getId());
                order.setOrderItems(items);
            }
        }
        return orders;
    }
    
    /**
     * 生成订单号
     */
    private String generateOrderNo() {
        return "ORD" + System.currentTimeMillis() + 
               (int)((Math.random() * 9 + 1) * 1000);
    }
}
