package com.store.dao;

import com.store.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DashboardDAO {

    private int getCount(String sql) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    private double getSum(String sql) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalProducts() {
        return getCount("SELECT COUNT(*) FROM products");
    }

    public int getTotalStaff() {
        return getCount("SELECT COUNT(*) FROM staff");
    }

    public int getTotalCustomers() {
        return getCount("SELECT COUNT(*) FROM customers");
    }

    public int getTotalOrders() {
        return getCount("SELECT COUNT(*) FROM orders");
    }

    public double getTotalRevenue() {
        return getSum("SELECT SUM(total_amount) FROM orders");
    }

    public double getTodaySales() {
        return getSum("SELECT SUM(total_amount) FROM orders WHERE DATE(order_date)=CURDATE()");
    }
}
