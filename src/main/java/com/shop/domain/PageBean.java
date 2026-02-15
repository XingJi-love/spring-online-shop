package com.shop.domain;

import java.io.Serializable;
import java.util.List;

/**
 * 分页对象
 * @param <T> 数据类型
 */
public class PageBean<T> implements Serializable {
    private int currentPage; // 当前页码
    private int pageSize; // 每页显示条数
    private int totalCount; // 总记录数
    private int totalPage; // 总页数
    private List<T> list; // 当前页数据

    public PageBean() {
    }

    public PageBean(int currentPage, int pageSize, int totalCount, List<T> list) {
        this.currentPage = currentPage;
        this.pageSize = pageSize;
        this.totalCount = totalCount;
        this.list = list;
        // 计算总页数
        this.totalPage = (totalCount % pageSize == 0) ? 
                         (totalCount / pageSize) : 
                         (totalCount / pageSize + 1);
    }

    public int getCurrentPage() {
        return currentPage;
    }

    public void setCurrentPage(int currentPage) {
        this.currentPage = currentPage;
    }

    public int getPageSize() {
        return pageSize;
    }

    public void setPageSize(int pageSize) {
        this.pageSize = pageSize;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount;
    }

    public int getTotalPage() {
        return totalPage;
    }

    public void setTotalPage(int totalPage) {
        this.totalPage = totalPage;
    }

    public List<T> getList() {
        return list;
    }

    public void setList(List<T> list) {
        this.list = list;
    }

    /**
     * 是否有上一页
     */
    public boolean hasPrevious() {
        return currentPage > 1;
    }

    /**
     * 是否有下一页
     */
    public boolean hasNext() {
        return currentPage < totalPage;
    }
}
