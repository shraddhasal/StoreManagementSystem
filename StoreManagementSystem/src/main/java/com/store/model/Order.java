package com.store.model;

import java.sql.Timestamp;

public class Order {

    private int orderId;
    private int customerId;
    private double totalAmount;
    private Timestamp orderDate;
    private String status;
    private String customerName;

    // ===== GETTERS & SETTERS =====

    public int getOrderId() {
        return orderId;
    }
 
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }
 
    public int getCustomerId() {
        return customerId;
    }
 
    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }
 
    public double getTotalAmount() {
        return totalAmount;
    }
 
    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }
 
    public Timestamp getOrderDate() {
        return orderDate;
    }
 
    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }
 
    public String getStatus() {
        return status;
    }
 
    public void setStatus(String status) {
        this.status = status;
    }
    // ✅ CUSTOMER NAME (for Billing list)
    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }
}
