<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.models.User" %>
<%
    User currentUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 1rem 0;
            transition: all 0.3s ease;
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            color: white !important;
            text-decoration: none;
            transition: transform 0.3s ease;
        }

        .navbar-brand:hover {
            transform: scale(1.05);
            color: #f8f9fa !important;
        }

        .nav-link {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            margin: 0 0.5rem;
            padding: 0.5rem 1rem !important;
            border-radius: 25px;
            transition: all 0.3s ease;
            position: relative;
            text-decoration: none;
        }

        .nav-link:hover {
            background: rgba(255,255,255,0.2);
            color: white !important;
            transform: translateY(-2px);
        }

        .nav-link i {
            margin-right: 0.5rem;
        }

        .navbar-text {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            background: rgba(255,255,255,0.1);
            padding: 0.5rem 1rem;
            border-radius: 25px;
            margin-right: 1rem !important;
        }

        .navbar-toggler {
            border: none;
            padding: 0.25rem 0.5rem;
        }

        .navbar-toggler:focus {
            box-shadow: none;
        }

        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 0.85%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
        }

        .dropdown-menu {
            background: white;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-radius: 10px;
            margin-top: 0.5rem;
        }

        .dropdown-item {
            color: #495057;
            font-weight: 500;
            padding: 0.7rem 1.5rem;
            transition: all 0.3s ease;
        }

        .dropdown-item:hover {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        @media (max-width: 991px) {
            .navbar-nav {
                padding-top: 1rem;
            }

            .nav-link {
                margin: 0.2rem 0;
            }
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container">
        <a class="navbar-brand" href="<%=request.getContextPath()%>/products">
            <i class="fas fa-shopping-bag me-2"></i>E-Commerce
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-nav ms-auto">
                <% if (currentUser != null) { %>
                <span class="navbar-text">
                    <i class="fas fa-user-circle me-2"></i>Bonjour, <%= currentUser.getUsername() %>
                </span>
                <a class="nav-link" href="<%=request.getContextPath()%>/cart">
                    <i class="fas fa-shopping-cart"></i>Panier
                </a>
                <% if ("ADMIN".equals(currentUser.getRole())) { %>
                <a class="nav-link" href="<%=request.getContextPath()%>/admin/products">
                    <i class="fas fa-cogs"></i>Administration
                </a>
                <% } %>
                <a class="nav-link" href="<%=request.getContextPath()%>/logout">
                    <i class="fas fa-sign-out-alt"></i>Déconnexion
                </a>
                <% } else { %>
                <a class="nav-link" href="<%=request.getContextPath()%>/popular">
                    <i class="fas fa-fire"></i>Top produits
                </a>
                <a class="nav-link" href="<%=request.getContextPath()%>/login">
                    <i class="fas fa-sign-in-alt"></i>Connexion
                </a>
                <a class="nav-link" href="<%=request.getContextPath()%>/register">
                    <i class="fas fa-user-plus"></i>Inscription
                </a>
                <% } %>
            </div>
        </div>
    </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>