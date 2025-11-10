package com.example.servlets;

import com.example.models.Product;
import com.example.services.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/popular")
public class PopularProductsServlet extends HttpServlet {

    private ProductService productService;

    @Override
    public void init() throws ServletException {
        productService = new ProductService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> popularProducts = productService.getPopularProducts(10); // top 10
        request.setAttribute("popularProducts", popularProducts);
        request.getRequestDispatcher("/WEB-INF/jsp/popular-products.jsp").forward(request, response);
    }
}
