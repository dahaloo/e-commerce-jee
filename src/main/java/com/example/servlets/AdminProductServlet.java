package com.example.servlets;

import com.example.services.ProductService;
import com.example.dao.CategoryDAO;
import com.example.models.Product;
import com.example.models.Category;
import com.example.models.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;


@WebServlet("/admin/products")
@MultipartConfig(fileSizeThreshold = 1024 * 1024,  //1MB
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10)
public class AdminProductServlet extends HttpServlet {
    private ProductService productService;
    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        productService = new ProductService();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Vérifier si l'utilisateur est admin
        if (!isAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès non autorisé");
            return;
        }

        String action = request.getParameter("action");

        if ("edit".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("id"));
            Product product = productService.getProductById(productId);
            List<Category> categories = categoryDAO.findAll();

            request.setAttribute("product", product);
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("/WEB-INF/jsp/admin/product-form.jsp").forward(request, response);

        } else if ("new".equals(action)) {
            List<Category> categories = categoryDAO.findAll();
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("/WEB-INF/jsp/admin/product-form.jsp").forward(request, response);


        }
        else if ("delete".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("id"));
            productService.deleteProduct(productId);
            response.sendRedirect(request.getContextPath() + "/admin/products");
        }

        else {
            List<Product> products = productService.getAllProducts();
            request.setAttribute("products", products);
            request.getRequestDispatcher("/WEB-INF/jsp/admin/products.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès non autorisé");
            return;
        }

        String action = request.getParameter("action");

        if ("save".equals(action)) {
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            Part filePart = request.getPart("imageFile");
            String imageUrl = null;

            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir = request.getServletContext().getRealPath("/uploads");

                File uploadFolder = new File(uploadDir);
                if (!uploadFolder.exists()) {
                    uploadFolder.mkdir();
                }
                String filePath = uploadDir + File.separator + fileName;
                filePart.write(filePath);

                imageUrl = request.getContextPath() + "/uploads/" + fileName;
            }else {
                imageUrl = request.getParameter("existingImageURL");
            }

            Product product = new Product(name, description, price, stock, categoryId, imageUrl);

            String productIdStr = request.getParameter("id");
            if (productIdStr != null && !productIdStr.isEmpty()) {
                // Modification
                product.setId(Integer.parseInt(productIdStr));
                productService.updateProduct(product);
            } else {
                // Création
                productService.saveProduct(product);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/products");
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");
            return user != null && "ADMIN".equals(user.getRole());
        }
        return false;
    }
}
