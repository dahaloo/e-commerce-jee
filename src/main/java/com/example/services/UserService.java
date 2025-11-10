package com.example.services;

import com.example.dao.UserDAO;
import com.example.models.User;

public class UserService {
    private UserDAO userDAO;

    public UserService() {
        this.userDAO = new UserDAO();
    }

    public User authenticate(String username, String password) {
        User user = userDAO.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    public boolean register(String username, String email, String password) {
        // Vérifier si l'utilisateur existe déjà
        if (userDAO.findByUsername(username) != null) {
            return false;
        }

        User user = new User(username, email, password, "USER");
        return userDAO.save(user);
    }

    public User findByUsername(String username) {
        return userDAO.findByUsername(username);
    }
}
