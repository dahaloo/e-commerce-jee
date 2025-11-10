package com.example.servlets;

import com.example.models.Product;
import com.example.services.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/product-detail")
public class ProductDetailServlet extends HttpServlet {
    private ProductService productService;

    @Override
    public void init() throws ServletException {
        productService = new ProductService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productIdStr = request.getParameter("id");

        if (productIdStr != null && !productIdStr.isEmpty()) {
            int productId = Integer.parseInt(productIdStr);
            Product product = productService.getProductById(productId);

            if (product != null) {
                long views = productService.getProductViews(productId);
                request.setAttribute("product", product);
                request.setAttribute("views", views);
                request.getRequestDispatcher("/WEB-INF/jsp/product-detail.jsp").forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Produit non trouvé");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/products");
        }
    }
}
