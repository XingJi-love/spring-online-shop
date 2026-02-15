package com.shop.utils;

import com.alibaba.druid.pool.DruidDataSourceFactory;

import javax.sql.DataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Properties;

/**
 * JDBC工具类
 * 使用Druid连接池管理数据库连接
 * 提供获取连接和释放资源的方法
 */
public class JDBCUtils {
    
    private static DataSource dataSource;

    static {
        try {
            // 加载配置文件
            Properties properties = new Properties();
            InputStream is = JDBCUtils.class.getClassLoader().getResourceAsStream("druid.properties");
            
            if (is == null) {
                throw new RuntimeException("找不到druid.properties配置文件！");
            }
            
            properties.load(is);
            
            // 创建Druid数据源
            dataSource = DruidDataSourceFactory.createDataSource(properties);
            
            System.out.println("Druid连接池初始化成功！");
            
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Druid连接池初始化失败！", e);
        }
    }

    /**
     * 获取数据库连接
     * @return Connection对象
     * @throws SQLException SQL异常
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    /**
     * 获取数据源对象
     * @return DataSource对象
     */
    public static DataSource getDataSource() {
        return dataSource;
    }

    /**
     * 释放资源（Statement和Connection）
     * @param stmt Statement对象
     * @param conn Connection对象
     */
    public static void close(Statement stmt, Connection conn) {
        close(null, stmt, conn);
    }

    /**
     * 释放资源（ResultSet、Statement和Connection）
     * @param rs ResultSet对象
     * @param stmt Statement对象
     * @param conn Connection对象
     */
    public static void close(ResultSet rs, Statement stmt, Connection conn) {
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        if (stmt != null) {
            try {
                stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        if (conn != null) {
            try {
                conn.close(); // 归还连接到连接池
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
