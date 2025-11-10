package com.example.services;

import com.example.dao.ProductDAO;
import com.example.models.CartItem;
import com.example.models.Product;
import com.example.utils.RedisConnection;
import redis.clients.jedis.Jedis;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class ProductService {
    private ProductDAO productDAO;

    public ProductService() {
        this.productDAO = new ProductDAO();
    }

    public List<Product> getAllProducts() {
        return productDAO.findAll();
    }

    public Product getProductById(int id) {
        Product product = productDAO.findById(id);
        if (product != null) {
            // Incrémenter le compteur de vues dans Redis
            incrementProductViews(id);
        }
        return product;
    }

    public List<Product> getProductsByCategory(int categoryId) {
        return productDAO.findByCategory(categoryId);
    }

    public List<Product> searchProducts(String keyword) {
        return productDAO.search(keyword);
    }

    public boolean saveProduct(Product product) {
        return productDAO.save(product);
    }

    public boolean updateProduct(Product product) {
        return productDAO.update(product);
    }

    public boolean updateStock(int productId, int quantity) {
        Product product = productDAO.findById(productId);
        if (product != null && product.getStock() >= quantity) {
            int newStock = product.getStock() - quantity;
            return productDAO.updateStock(productId, newStock);
        }
        return false;
    }

    private void incrementProductViews(int productId) {
        Jedis jedis = null;
        try {
            jedis = RedisConnection.getJedis();
            jedis.incr("product_views:" + productId);
            jedis.zincrby("popular_products",1,String.valueOf(productId));
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            RedisConnection.returnJedis(jedis);
        }
    }

    public long getProductViews(int productId) {
        Jedis jedis = null;
        try {
            jedis = RedisConnection.getJedis();
            String views = jedis.get("product_views:" + productId);
            return views != null ? Long.parseLong(views) : 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            RedisConnection.returnJedis(jedis);
        }
        return 0;
    }

    public List<Product> getPopularProducts(int limit) {
        List<Product> popularProducts = new ArrayList<>();
        Jedis jedis = null;

        try {
            jedis = RedisConnection.getJedis();

            // ✅ Obtenir les IDs des produits les plus populaires
            List<String> ids = jedis.zrevrange("popular_products",0,limit - 1);

            for (String idStr : ids) {
                int id = Integer.parseInt(idStr);
                Product product = productDAO.findById(id);
                if (product != null) {
                    popularProducts.add(product);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            RedisConnection.returnJedis(jedis);
        }

        return popularProducts;
    }

    // Pour panier
    public double getCartTotal(Map<Integer, CartItem> cart) {
        double total = 0.0;
        for (CartItem item : cart.values()) {
            total += item.getPrice() * item.getQuantity();
        }
        return total;
    }
    public boolean deleteProduct(int id){
        return productDAO.delete(id);
    }

    public List<CartItem> getCartItems(Map<Integer, CartItem> cart) {
        return new ArrayList<>(cart.values());
    }
}
