<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Footer E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .footer-custom {
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            color: white;
            margin-top: 5rem;
            position: relative;
            overflow: hidden;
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

        @media (max-width: 768px) {
            .footer-content {
                padding: 2rem 0 1rem;
            }

            .social-links {
                margin-top: 1rem;
                text-align: center;
            }
        }
    </style>
</head>
<body>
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
                            Antananarivo
                        </div>
                        <div>
                            <i class="fas fa-phone"></i>
                            034000011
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
    document.addEventListener("DOMContentLoaded", function () {
        document.querySelectorAll(".quantity-input").forEach(input => {
            input.addEventListener("change", function () {
                const productId = this.dataset.productId;
                const quantity = this.value;

                fetch("<%=request.getContextPath()%>/cart", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: new URLSearchParams({
                        action: "update",
                        productId: productId,
                        quantity: quantity
                    })
                })
                    .then(response => response.json())
                    .then(data => {
                        // Mettre à jour le sous-total du produit
                        const subtotalCell = document.querySelector(`.price[data-product-id='${productId}']`);
                        if (subtotalCell) {
                            subtotalCell.textContent = data.newSubtotal.toFixed(2) + " €";
                        }

                        // Mettre à jour le total du panier
                        const cartTotalCell = document.getElementById("cart-total");
                        if (cartTotalCell) {
                            cartTotalCell.textContent = data.newTotal.toFixed(2) + " €";
                        }
                    })
                    .catch(error => {
                        console.error("Erreur AJAX :", error);
                    });
            });
        });
    });
</script>

</body>
</html>