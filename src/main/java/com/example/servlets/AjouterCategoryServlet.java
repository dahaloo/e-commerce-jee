package com.example.servlets;

import com.example.dao.CategoryDAO;
import com.example.models.Category;
import com.example.models.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/add-category")
public class AjouterCategoryServlet extends HttpServlet {
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès non autorisé");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/jsp/admin/add-category.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès non autorisé");
            return;
        }

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String redirectUrl = request.getParameter("redirect");

        Category category = new Category(name, description);
        categoryDAO.save(category);

        if (redirectUrl != null && !redirectUrl.isEmpty()) {
            response.sendRedirect(request.getContextPath() + redirectUrl);
        }else {

            response.sendRedirect(request.getContextPath() + "/admin/add-category?success=true");
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        return user != null && "ADMIN".equals(user.getRole());
    }
}
