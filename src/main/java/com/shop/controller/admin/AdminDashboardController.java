package com.shop.controller.admin;

import com.shop.domain.Order;
import com.shop.service.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 后台控制台Dashboard Controller
 */
@Controller
@RequestMapping("/admin")
public class AdminDashboardController {
    
    @Autowired
    private DashboardService dashboardService;
    
    /**
     * 控制台首页
     */
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        // 总体统计数据
        int totalOrders = dashboardService.getTotalOrders();
        BigDecimal totalRevenue = dashboardService.getTotalRevenue();
        int totalProducts = dashboardService.getTotalProducts();
        int totalUsers = dashboardService.getTotalUsers();
        
        // 今日数据
        BigDecimal todaySales = dashboardService.getTodaySales();
        BigDecimal yesterdaySales = dashboardService.getYesterdaySales();
        double salesGrowth = calculateGrowthRate(todaySales, yesterdaySales);
        
        int todayOrderCount = dashboardService.getTodayOrderCount();
        int yesterdayOrderCount = dashboardService.getYesterdayOrderCount();
        double orderGrowth = calculateGrowthRate(todayOrderCount, yesterdayOrderCount);
        
        int todayNewUserCount = dashboardService.getTodayNewUserCount();
        int yesterdayNewUserCount = dashboardService.getYesterdayNewUserCount();
        double userGrowth = calculateGrowthRate(todayNewUserCount, yesterdayNewUserCount);
        
        // 本周数据
        int thisWeekProducts = totalProducts; // 本周商品数（简化处理）
        int lastWeekProducts = totalProducts - todayNewUserCount; // 上周商品数（简化处理）
        double productGrowth = calculateGrowthRate(thisWeekProducts, lastWeekProducts);
        
        // 库存告急商品数
        int lowStockCount = dashboardService.getLowStockProductCount();
        
        // 7日销售走势
        List<Map<String, Object>> weeklySales = dashboardService.getWeeklySales(7);
        
        // 商品分类占比
        List<Map<String, Object>> categoryDistribution = dashboardService.getCategoryDistribution();
        
        // 热销商品 TOP 10
        List<Map<String, Object>> topProducts = dashboardService.getTopProducts(10);
        
        // 最新订单
        List<Order> recentOrders = dashboardService.getRecentOrders(10);
        
        // 添加到模型
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("totalRevenue", totalRevenue);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("totalUsers", totalUsers);
        
        model.addAttribute("todaySales", todaySales);
        model.addAttribute("salesGrowth", String.format("%.1f", Math.abs(salesGrowth)));
        model.addAttribute("salesGrowthPositive", salesGrowth >= 0);
        
        model.addAttribute("todayOrderCount", todayOrderCount);
        model.addAttribute("orderGrowth", String.format("%.1f", Math.abs(orderGrowth)));
        model.addAttribute("orderGrowthPositive", orderGrowth >= 0);
        
        model.addAttribute("todayNewUserCount", todayNewUserCount);
        model.addAttribute("userGrowth", String.format("%.1f", Math.abs(userGrowth)));
        model.addAttribute("userGrowthPositive", userGrowth >= 0);
        
        model.addAttribute("productGrowth", String.format("%.1f", Math.abs(productGrowth)));
        model.addAttribute("productGrowthPositive", productGrowth >= 0);
        
        model.addAttribute("lowStockCount", lowStockCount);
        model.addAttribute("weeklySales", weeklySales);
        model.addAttribute("categoryDistribution", categoryDistribution);
        model.addAttribute("topProducts", topProducts);
        model.addAttribute("recentOrders", recentOrders);
        
        return "admin/dashboard";
    }
    
    /**
     * 后台首页重定向到控制台
     */
    @GetMapping("")
    public String index() {
        return "redirect:/admin/dashboard";
    }
    
    /**
     * 获取销售趋势数据（AJAX接口）
     */
    @GetMapping("/dashboard/sales")
    @ResponseBody
    public Map<String, Object> getSalesData(@RequestParam(defaultValue = "week") String period) {
        Map<String, Object> result = new HashMap<>();
        
        int days;
        switch (period) {
            case "month":
                days = 30;
                break;
            case "week":
            default:
                days = 7;
                break;
        }
        
        List<Map<String, Object>> salesData = dashboardService.getWeeklySales(days);
        result.put("success", true);
        result.put("data", salesData);
        
        return result;
    }
    
    /**
     * 计算增长率
     */
    private double calculateGrowthRate(BigDecimal today, BigDecimal yesterday) {
        if (yesterday.compareTo(BigDecimal.ZERO) == 0) {
            return today.compareTo(BigDecimal.ZERO) > 0 ? 100.0 : 0.0;
        }
        return today.subtract(yesterday)
                .divide(yesterday, 4, RoundingMode.HALF_UP)
                .multiply(new BigDecimal("100"))
                .doubleValue();
    }
    
    /**
     * 计算增长率（整数版本）
     */
    private double calculateGrowthRate(int today, int yesterday) {
        if (yesterday == 0) {
            return today > 0 ? 100.0 : 0.0;
        }
        return ((double) (today - yesterday) / yesterday) * 100;
    }
}
