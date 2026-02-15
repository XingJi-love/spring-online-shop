package com.shop.service.impl;

import com.shop.domain.Order;
import com.shop.mapper.DashboardMapper;
import com.shop.service.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

/**
 * 控制台统计Service实现类
 */
@Service
public class DashboardServiceImpl implements DashboardService {
    
    @Autowired
    private DashboardMapper dashboardMapper;
    
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    
    @Override
    public BigDecimal getTodaySales() {
        String today = LocalDate.now().format(DATE_FORMATTER);
        BigDecimal sales = dashboardMapper.getSalesByDate(today);
        return sales != null ? sales : BigDecimal.ZERO;
    }
    
    @Override
    public int getTodayOrderCount() {
        String today = LocalDate.now().format(DATE_FORMATTER);
        return dashboardMapper.getOrderCountByDate(today);
    }
    
    @Override
    public int getTodayNewUserCount() {
        String today = LocalDate.now().format(DATE_FORMATTER);
        return dashboardMapper.getNewUserCountByDate(today);
    }
    
    @Override
    public int getLowStockProductCount() {
        return dashboardMapper.getLowStockProductCount(10);
    }
    
    @Override
    public List<Map<String, Object>> getWeeklySales(int days) {
        return dashboardMapper.getWeeklySales(days);
    }
    
    @Override
    public List<Map<String, Object>> getCategoryDistribution() {
        return dashboardMapper.getCategoryDistribution();
    }
    
    @Override
    public List<Order> getRecentOrders(int limit) {
        return dashboardMapper.getRecentOrders(limit);
    }
    
    @Override
    public BigDecimal getYesterdaySales() {
        String yesterday = LocalDate.now().minusDays(1).format(DATE_FORMATTER);
        BigDecimal sales = dashboardMapper.getSalesByDate(yesterday);
        return sales != null ? sales : BigDecimal.ZERO;
    }
    
    @Override
    public int getYesterdayOrderCount() {
        String yesterday = LocalDate.now().minusDays(1).format(DATE_FORMATTER);
        return dashboardMapper.getOrderCountByDate(yesterday);
    }
    
    @Override
    public int getYesterdayNewUserCount() {
        String yesterday = LocalDate.now().minusDays(1).format(DATE_FORMATTER);
        return dashboardMapper.getNewUserCountByDate(yesterday);
    }
    
    @Override
    public List<Map<String, Object>> getTopProducts(int limit) {
        return dashboardMapper.getTopProducts(limit);
    }
    
    @Override
    public int getTotalProducts() {
        return dashboardMapper.getTotalProducts();
    }
    
    @Override
    public int getTotalUsers() {
        return dashboardMapper.getTotalUsers();
    }
    
    @Override
    public int getTotalOrders() {
        return dashboardMapper.getTotalOrders();
    }
    
    @Override
    public BigDecimal getTotalRevenue() {
        BigDecimal revenue = dashboardMapper.getTotalRevenue();
        return revenue != null ? revenue : BigDecimal.ZERO;
    }
}
