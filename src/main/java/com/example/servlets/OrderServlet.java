package com.example.servlets;

import com.example.dao.OrderDAO;
import com.example.models.CartItem;
import com.example.models.Order;
import com.example.models.User;
import com.example.services.CartService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        @SuppressWarnings("unchecked")
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            request.setAttribute("error", "Votre panier est vide.");
            request.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(request, response);
            return;
        }

        CartService cartService = new CartService();
        double total = cartService.getCartTotal(cart);
        List<CartItem> items = cartService.getCartItems(cart);

        // Création de l'objet Order (en mémoire)
        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(total);
        order.setStatus("PENDING"); // par défaut

        // Enregistrement en base via DAO
        boolean success = orderDAO.save(order, items);

        if (success) {
            cart.clear(); // vider le panier
            session.setAttribute("cart", cart);
            response.sendRedirect(request.getContextPath() + "/order-success");
            return;
        } else {
            request.setAttribute("error", "Une erreur est survenue lors de la commande.");
            request.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(request, response);
        }


    }
}
