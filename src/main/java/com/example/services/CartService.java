package com.example.services;

import com.example.models.CartItem;
import com.example.dao.ProductDAO;
import com.example.models.Product;
import java.util.HashMap;
import java.util.List;
import java.util.ArrayList;
import java.util.Map;

public class CartService {
    private ProductDAO productDAO;

    public CartService() {
        this.productDAO = new ProductDAO();
    }

    public void addToCart(Map<Integer, CartItem> cart, int productId, int quantity) {
        Product product = productDAO.findById(productId);
        if (product != null) {
            CartItem item = cart.get(productId);
            int currentQuantityInCart = (item != null) ? item.getQuantity() : 0;
            int totalRequested = currentQuantityInCart + quantity;

            if (product.getStock() >= totalRequested) {
                if (item != null) {
                    item.setQuantity(totalRequested);
                } else {
                    cart.put(productId, new CartItem(productId, product.getName(), product.getPrice(), quantity));
                }
            } else {
                // Optionnel : afficher un message d'erreur ou notifier que la quantité dépasse le stock
                System.out.println("Stock insuffisant pour le produit ID " + productId);
            }
        }

    }

    public void removeFromCart(Map<Integer, CartItem> cart, int productId) {
        cart.remove(productId);
    }

    public void updateQuantity(Map<Integer, CartItem> cart, int productId, int quantity) {
        CartItem item = cart.get(productId);
        if (item != null) {
            Product product = productDAO.findById(productId);
            if (product != null && quantity <= product.getStock()) {
                if (quantity <= 0) {
                    removeFromCart(cart, productId);
                } else {
                    item.setQuantity(quantity);
                }
            } else {
                // Optionnel : afficher un message d'erreur ou notifier que la quantité dépasse le stock
                System.out.println("Stock insuffisant pour mettre à jour le produit ID " + productId);
            }
        }
    }


    public double getCartTotal(Map<Integer, CartItem> cart) {
        return cart.values().stream()
                .mapToDouble(CartItem::getSubTotal)
                .sum();
    }

    public List<CartItem> getCartItems(Map<Integer, CartItem> cart) {
        return new ArrayList<>(cart.values());
    }

    public void clearCart(Map<Integer, CartItem> cart) {
        cart.clear();
    }
}
