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
    <title>Connexion - E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* Structure générale */
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {

            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);

        }


        /* Header styles */
        .navbar-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 1rem 0;
            transition: all 0.3s ease;
            position: relative;
            z-index: 10;
            margin-bottom: 2cm; /* Espacement de 2cm après le header */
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

        /* Main content area */
        .main-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            padding: 2rem;
            min-height: 0;
            margin-bottom: 2cm; /* Espacement de 2cm avant le footer */
        }

        /* Animated background elements */
        .bg-animation {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
            pointer-events: none;
        }

        .bg-animation::before {
            content: '';
            position: absolute;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: float 20s infinite linear;
        }

        @keyframes float {
            0% { transform: translateX(-50%) translateY(-50%) rotate(0deg); }
            100% { transform: translateX(-50%) translateY(-50%) rotate(360deg); }
        }

        /* Glassmorphism container */
        .auth-container {
            position: relative;
            z-index: 2;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 40px;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 25px 45px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: slideIn 0.8s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .auth-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .auth-header h1 {
            color: white;
            font-size: 2.5em;
            font-weight: 300;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 8px;
            font-weight: 500;
            font-size: 0.95em;
        }

        .form-group input {
            width: 100%;
            padding: 15px 20px;
            border: none;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            font-size: 1em;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .form-group input:focus {
            outline: none;
            background: rgba(255, 255, 255, 0.2);
            border-color: rgba(255, 255, 255, 0.4);
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .form-group input::placeholder {
            color: rgba(255, 255, 255, 0.6);
        }

        .btn-login {
            width: 100%;
            padding: 15px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            overflow: hidden;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(255, 107, 107, 0.3);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .btn-login::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s;
        }

        .btn-login:hover::before {
            left: 100%;
        }

        .signup-link {
            text-align: center;
            margin-top: 25px;
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.9em;
        }

        .signup-link a {
            color: white;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
            color: #ff6b6b;
        }

        /* Alert styles */
        .alert {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            animation: shake 0.5s ease-in-out;
        }

        .alert-danger {
            background: rgba(255, 107, 107, 0.2);
            color: white;
            border: 1px solid rgba(255, 107, 107, 0.3);
        }

        .alert-success {
            background: rgba(107, 255, 107, 0.2);
            color: white;
            border: 1px solid rgba(107, 255, 107, 0.3);
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        /* Footer styles */
        .footer-custom {
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            color: white;
            position: relative;
            overflow: hidden;
            z-index: 10;
        }

        .footer-custom::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2, #667eea);
            background-size: 200% 100%;
            animation: gradientShift 3s ease-in-out infinite;
        }

        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        .footer-content {
            padding: 3rem 0 2rem;
        }

        .footer-brand {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #ecf0f1;
        }

        .footer-brand i {
            margin-right: 0.5rem;
            color: #667eea;
        }

        .footer-links {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .footer-links li {
            margin-bottom: 0.5rem;
        }

        .footer-links a {
            color: #bdc3c7;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
        }

        .footer-links a:hover {
            color: #667eea;
            transform: translateX(5px);
        }

        .footer-links a i {
            margin-right: 0.5rem;
            width: 16px;
        }

        .social-links {
            margin-top: 1.5rem;
        }

        .social-links a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background: rgba(255,255,255,0.1);
            color: #bdc3c7;
            text-decoration: none;
            border-radius: 50%;
            margin: 0 0.5rem;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .social-links a:hover {
            background: #667eea;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .footer-bottom {
            background: rgba(0,0,0,0.2);
            padding: 1.5rem 0;
            border-top: 1px solid rgba(255,255,255,0.1);
        }

        .footer-bottom p {
            margin: 0;
            color: #95a5a6;
        }

        .footer-info {
            background: rgba(255,255,255,0.05);
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 2rem;
            backdrop-filter: blur(10px);
        }

        .footer-info h6 {
            color: #ecf0f1;
            margin-bottom: 0.5rem;
            font-weight: 600;
        }

        .footer-info p {
            color: #bdc3c7;
            margin: 0;
            font-size: 0.9rem;
        }

        .contact-info {
            margin-top: 1rem;
        }

        .contact-info div {
            margin-bottom: 0.5rem;
            color: #bdc3c7;
        }

        .contact-info i {
            margin-right: 0.5rem;
            width: 16px;
            color: #667eea;
        }

        /* Responsive design */
        @media (max-width: 991px) {
            .navbar-nav {
                padding-top: 1rem;
            }

            .nav-link {
                margin: 0.2rem 0;
            }
        }

        @media (max-width: 768px) {
            .auth-container {
                padding: 25px;
            }

            .auth-header h1 {
                font-size: 2em;
            }

            .main-content {
                padding: 1rem;
            }

            .footer-content {
                padding: 2rem 0 1rem;
            }

            .social-links {
                margin-top: 1rem;
                text-align: center;
            }

            /* Réduire l'espacement sur mobile pour un meilleur affichage */
            .navbar-custom {
                margin-bottom: 1cm;
            }

            .main-content {
                margin-bottom: 1cm;
            }
        }
    </style>
</head>
<body>
<div class="bg-animation"></div>

<!-- Header -->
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

<!-- Main content -->
<main class="main-content">
    <div class="auth-container">
        <div class="auth-header">
            <h1>Connexion</h1>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } %>
        <% if (request.getAttribute("success") != null) { %>
        <div class="alert alert-success"><%= request.getAttribute("success") %></div>
        <% } %>

        <form method="post">
            <div class="form-group">
                <label for="username">Nom d'utilisateur</label>
                <input type="text" name="username" id="username" placeholder="Entrez votre nom d'utilisateur" required>
            </div>

            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input type="password" name="password" id="password" placeholder="Entrez votre mot de passe" required>
            </div>

            <button type="submit" class="btn-login">Se connecter</button>
        </form>

        <div class="signup-link">
            Pas encore de compte ? <a href="<%=request.getContextPath()%>/register" class="btn btn-link">S'inscrire</a>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="footer-custom">
    <div class="container">
        <div class="footer-content">
            <div class="row">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="footer-brand">
                        <i class="fas fa-shopping-bag"></i>E-Commerce
                    </div>
                    <div class="footer-info">
                        <h6>Votre boutique en ligne de confiance</h6>
                        <p>Découvrez une sélection premium de produits avec une livraison rapide et un service client exceptionnel.</p>
                    </div>
                    <div class="social-links">
                        <a href="#" title="Facebook">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="#" title="Twitter">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="#" title="Instagram">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="#" title="LinkedIn">
                            <i class="fab fa-linkedin-in"></i>
                        </a>
                    </div>
                </div>

                <div class="col-lg-3 col-md-6 mb-4">
                    <h6 class="footer-brand">Navigation</h6>
                    <ul class="footer-links">
                        <li><a href="<%=request.getContextPath()%>/products"><i class="fas fa-box"></i>Produits</a></li>
                        <li><a href="<%=request.getContextPath()%>/popular"><i class="fas fa-fire"></i>Top produits</a></li>
                        <li><a href="<%=request.getContextPath()%>/cart"><i class="fas fa-shopping-cart"></i>Panier</a></li>
                        <li><a href="<%=request.getContextPath()%>/login"><i class="fas fa-sign-in-alt"></i>Connexion</a></li>
                    </ul>
                </div>

                <div class="col-lg-2 col-md-6 mb-4">
                    <h6 class="footer-brand">Support</h6>
                    <ul class="footer-links">
                        <li><a href="#"><i class="fas fa-question-circle"></i>Aide</a></li>
                        <li><a href="#"><i class="fas fa-truck"></i>Livraison</a></li>
                        <li><a href="#"><i class="fas fa-undo"></i>Retours</a></li>
                        <li><a href="#"><i class="fas fa-shield-alt"></i>Garantie</a></li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6 mb-4">
                    <h6 class="footer-brand">Contact</h6>
                    <div class="contact-info">
                        <div>
                            <i class="fas fa-map-marker-alt"></i>
                            Antanarivo
                        </div>
                        <div>
                            <i class="fas fa-phone"></i>
                            0340000001
                        </div>
                        <div>
                            <i class="fas fa-envelope"></i>
                            contact@ecommerce.mg
                        </div>
                        <div>
                            <i class="fas fa-clock"></i>
                            Lun-Ven: 9h-18h
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <p>&copy; 2025 E-Commerce</p>
                </div>
                <div class="col-md-6 text-md-end">
                </div>
            </div>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Animation des inputs au focus
    document.querySelectorAll('input').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'scale(1.02)';
        });

        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });

    // Animation du bouton de connexion
    document.querySelector('.btn-login').addEventListener('click', function(e) {
        if (this.querySelector('.ripple')) {
            this.querySelector('.ripple').remove();
        }

        const ripple = document.createElement('span');
        ripple.className = 'ripple';
        const rect = this.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        ripple.style.width = ripple.style.height = size + 'px';
        ripple.style.left = (e.clientX - rect.left - size / 2) + 'px';
        ripple.style.top = (e.clientY - rect.top - size / 2) + 'px';
        this.appendChild(ripple);
    });

    // Validation du formulaire
    document.querySelector('form').addEventListener('submit', function(e) {
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;

        if (username.length < 3) {
            e.preventDefault();
            alert('Le nom d\'utilisateur doit contenir au moins 3 caractères.');
            return;
        }

        if (password.length < 6) {
            e.preventDefault();
            alert('Le mot de passe doit contenir au moins 6 caractères.');
            return;
        }
    });
</script>
</body>
</html>