package com.ecommerce.dao;

import com.ecommerce.model.Order;
import com.ecommerce.model.OrderItem;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {
    
    public boolean createOrder(Order order, List<OrderItem> orderItems) {
        Connection conn = null;
        PreparedStatement orderStmt = null;
        PreparedStatement itemStmt = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction
            
            // Insert order
            String orderSql = "INSERT INTO orders (user_id, order_number, total_amount, shipping_address, " +
                             "billing_address, phone, email, payment_method) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            
            orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setInt(1, order.getUserId());
            orderStmt.setString(2, order.getOrderNumber());
            orderStmt.setBigDecimal(3, order.getTotalAmount());
            orderStmt.setString(4, order.getShippingAddress());
            orderStmt.setString(5, order.getBillingAddress());
            orderStmt.setString(6, order.getPhone());
            orderStmt.setString(7, order.getEmail());
            orderStmt.setString(8, order.getPaymentMethod());
            
            int orderResult = orderStmt.executeUpdate();
            
            if (orderResult > 0) {
                // Get generated order ID
                rs = orderStmt.getGeneratedKeys();
                int orderId = 0;
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
                
                // Insert order items
                String itemSql = "INSERT INTO order_items (order_id, product_id, product_name, " +
                               "quantity, price, total_price) VALUES (?, ?, ?, ?, ?, ?)";
                
                itemStmt = conn.prepareStatement(itemSql);
                
                for (OrderItem item : orderItems) {
                    itemStmt.setInt(1, orderId);
                    itemStmt.setInt(2, item.getProductId());
                    itemStmt.setString(3, item.getProductName());
                    itemStmt.setInt(4, item.getQuantity());
                    itemStmt.setBigDecimal(5, item.getPrice());
                    itemStmt.setBigDecimal(6, item.getTotalPrice());
                    itemStmt.addBatch();
                }
                
                itemStmt.executeBatch();
                conn.commit(); // Commit transaction
                
                System.out.println("✅ Order created successfully: " + order.getOrderNumber());
                return true;
            }
            
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                System.err.println("❌ Error rolling back transaction: " + ex.getMessage());
            }
            System.err.println("❌ Error creating order: " + e.getMessage());
            e.printStackTrace();
            
        } finally {
            // Properly close all resources
            try {
                if (rs != null) rs.close();
                if (orderStmt != null) orderStmt.close();
                if (itemStmt != null) itemStmt.close();
                if (conn != null) {
                    conn.setAutoCommit(true);
                    DatabaseConnection.closeConnection(conn);
                }
            } catch (SQLException e) {
                System.err.println("❌ Error closing database resources: " + e.getMessage());
            }
        }
        return false;
    }
    
    public Order getOrderByNumber(String orderNumber) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            String sql = "SELECT * FROM orders WHERE order_number = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, orderNumber);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderNumber(rs.getString("order_number"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setBillingAddress(rs.getString("billing_address"));
                order.setPhone(rs.getString("phone"));
                order.setEmail(rs.getString("email"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setCreatedAt(rs.getTimestamp("created_at"));
                
                // Get order items
                order.setOrderItems(getOrderItems(order.getId()));
                return order;
            }
        } catch (SQLException e) {
            System.err.println("❌ Error fetching order: " + e.getMessage());
            e.printStackTrace();
        } finally {
            // Properly close resources
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) DatabaseConnection.closeConnection(conn);
            } catch (SQLException e) {
                System.err.println("❌ Error closing database resources: " + e.getMessage());
            }
        }
        return null;
    }
    
    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            String sql = "SELECT * FROM order_items WHERE order_id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, orderId);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setProductName(rs.getString("product_name"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getBigDecimal("price"));
                item.setTotalPrice(rs.getBigDecimal("total_price"));
                items.add(item);
            }
        } catch (SQLException e) {
            System.err.println("❌ Error fetching order items: " + e.getMessage());
            e.printStackTrace();
        } finally {
            // Properly close resources
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) DatabaseConnection.closeConnection(conn);
            } catch (SQLException e) {
                System.err.println("❌ Error closing database resources: " + e.getMessage());
            }
        }
        return items;
    }
}
