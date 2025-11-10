package com.example.dao;

import com.example.models.CartItem;
import com.example.models.Order;
import com.example.utils.DatabaseConnection;

import java.sql.*;
import java.util.List;

public class OrderDAO {

    public boolean save(Order order, List<CartItem> items) {
        try (Connection conn = DatabaseConnection.getConnection()) {
            conn.setAutoCommit(false);

            // Insérer la commande
            String insertOrderSQL = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, ?)";
            try (PreparedStatement stmt = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS)) {
                stmt.setInt(1, order.getUserId());
                stmt.setDouble(2, order.getTotalAmount());
                stmt.setString(3, order.getStatus());
                stmt.executeUpdate();

                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    int orderId = rs.getInt(1);

                    // Insérer les items
                    String insertItemSQL = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement itemStmt = conn.prepareStatement(insertItemSQL)) {
                        for (CartItem item : items) {
                            itemStmt.setInt(1, orderId);
                            itemStmt.setInt(2, item.getProductId());
                            itemStmt.setInt(3, item.getQuantity());
                            itemStmt.setDouble(4, item.getPrice());
                            itemStmt.addBatch();
                        }
                        itemStmt.executeBatch();
                    }

                    // Mettre à jour le stock
                    String updateStockSQL = "UPDATE products SET stock = stock - ? WHERE id = ?";
                    try (PreparedStatement stockStmt = conn.prepareStatement(updateStockSQL)) {
                        for (CartItem item : items) {
                            stockStmt.setInt(1, item.getQuantity());
                            stockStmt.setInt(2, item.getProductId());
                            stockStmt.addBatch();
                        }
                        stockStmt.executeBatch();
                    }

                    conn.commit();
                    return true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}