<%@ page import="com.example.models.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="Layout/header.jsp" %>

<%
    Product product = (Product) request.getAttribute("product");
    Long views = (Long) request.getAttribute("views");
%>

<style>
    .product-container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 2rem;
    }

    .product-breadcrumb {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        padding: 1rem 2rem;
        border-radius: 15px;
        margin-bottom: 2rem;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }

    .product-gallery {
        position: relative;
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
    }

    .product-gallery:hover {
        transform: translateY(-5px);
    }

    .product-image {
        width: 100%;
        height: 500px;
        object-fit: cover;
        transition: transform 0.3s ease;
    }

    .product-image:hover {
        transform: scale(1.05);
    }

    .no-image-placeholder {
        height: 500px;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        flex-direction: column;
        color: #6c757d;
        font-size: 1.2rem;
    }

    .no-image-icon {
        font-size: 4rem;
        margin-bottom: 1rem;
        opacity: 0.5;
    }

    .product-info {
        padding: 2rem;
        background: white;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        height: fit-content;
    }

    .product-title {
        font-size: 2.5rem;
        font-weight: 700;
        color: #2c3e50;
        margin-bottom: 1rem;
        line-height: 1.2;
    }

    .product-description {
        font-size: 1.2rem;
        color: #6c757d;
        line-height: 1.6;
        margin-bottom: 2rem;
    }

    .product-price {
        font-size: 2.5rem;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 1.5rem;
    }

    .product-stats {
        display: flex;
        gap: 2rem;
        margin-bottom: 2rem;
        flex-wrap: wrap;
    }

    .stat-item {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        padding: 1rem 1.5rem;
        border-radius: 15px;
        text-align: center;
        flex: 1;
        min-width: 120px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.05);
    }

    .stat-value {
        font-size: 1.5rem;
        font-weight: 700;
        color: #2c3e50;
        display: block;
    }

    .stat-label {
        font-size: 0.9rem;
        color: #6c757d;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-top: 0.5rem;
    }

    .stock-available {
        color: #28a745;
    }

    .stock-low {
        color: #ffc107;
    }

    .stock-out {
        color: #dc3545;
    }

    .quantity-section {
        background: #f8f9fa;
        padding: 1.5rem;
        border-radius: 15px;
        margin-bottom: 2rem;
        border: 2px solid #e9ecef;
    }

    .quantity-label {
        font-size: 1.1rem;
        font-weight: 600;
        color: #2c3e50;
        margin-bottom: 0.5rem;
    }

    .quantity-controls {
        display: flex;
        align-items: center;
        gap: 1rem;
    }

    .quantity-btn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        color: white;
        width: 40px;
        height: 40px;
        border-radius: 50%;
        font-size: 1.2rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .quantity-btn:hover {
        transform: scale(1.1);
        box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
    }

    .quantity-input {
        width: 80px;
        text-align: center;
        border: 2px solid #e9ecef;
        border-radius: 10px;
        padding: 0.5rem;
        font-size: 1.2rem;
        font-weight: 600;
    }

    .quantity-input:focus {
        outline: none;
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .btn-add-cart {
        background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        border: none;
        color: white;
        padding: 1rem 2rem;
        border-radius: 15px;
        font-size: 1.2rem;
        font-weight: 600;
        width: 100%;
        margin-bottom: 1rem;
        transition: all 0.3s ease;
        box-shadow: 0 5px 20px rgba(40, 167, 69, 0.3);
    }

    .btn-add-cart:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 30px rgba(40, 167, 69, 0.4);
    }

    .btn-add-cart:active {
        transform: translateY(0);
    }

    .btn-back {
        background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
        border: none;
        color: white;
        padding: 1rem 2rem;
        border-radius: 15px;
        font-size: 1.1rem;
        font-weight: 600;
        text-decoration: none;
        display: inline-block;
        transition: all 0.3s ease;
        width: 100%;
        text-align: center;
    }

    .btn-back:hover {
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 10px 30px rgba(108, 117, 125, 0.4);
    }

    .out-of-stock-alert {
        background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
        border: 2px solid #f1aeb5;
        color: #721c24;
        padding: 1.5rem;
        border-radius: 15px;
        margin-bottom: 2rem;
        text-align: center;
        font-size: 1.1rem;
        font-weight: 600;
    }

    .views-counter {
        background: linear-gradient(135deg, #d1ecf1 0%, #b8daff 100%);
        color: #0c5460;
        padding: 0.5rem 1rem;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 600;
        display: inline-block;
        margin-bottom: 1rem;
    }

    .product-features {
        margin-top: 2rem;
        padding: 1.5rem;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        border-radius: 15px;
    }

    .features-title {
        font-size: 1.2rem;
        font-weight: 600;
        color: #2c3e50;
        margin-bottom: 1rem;
    }

    .feature-item {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        margin-bottom: 0.5rem;
        color: #495057;
    }

    .feature-icon {
        color: #28a745;
        font-weight: 600;
    }

    @media (max-width: 768px) {
        .product-container {
            padding: 1rem;
        }

        .product-title {
            font-size: 2rem;
        }

        .product-price {
            font-size: 2rem;
        }

        .product-stats {
            flex-direction: column;
            gap: 1rem;
        }

        .stat-item {
            min-width: 100%;
        }
    }
</style>

<div class="product-container">
    <div class="product-breadcrumb">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="<%=request.getContextPath()%>/products">🏠 Produits</a></li>
                <li class="breadcrumb-item active" aria-current="page">📦 <%= product.getName() %></li>
            </ol>
        </nav>
    </div>

    <div class="row">
        <div class="col-lg-7 mb-4">
            <div class="product-gallery">
                <% if (product.getImageUrl() != null && !product.getImageUrl().isEmpty()) { %>
                <img src="<%= product.getImageUrl() %>" class="product-image" alt="<%= product.getName() %>">
                <% } else { %>
                <div class="no-image-placeholder">
                    <div class="no-image-icon">🖼️</div>
                    <span>Pas d'image disponible</span>
                </div>
                <% } %>
            </div>
        </div>

        <div class="col-lg-5">
            <div class="product-info">
                <div class="views-counter">
                    👁️ <%= views %> vues
                </div>

                <h1 class="product-title"><%= product.getName() %></h1>

                <p class="product-description"><%= product.getDescription() %></p>

                <div class="product-price">
                    <%= String.format("%.2f", product.getPrice()) %> €
                </div>

                <div class="product-stats">
                    <div class="stat-item">
                        <span class="stat-value <%= product.getStock() > 10 ? "stock-available" : (product.getStock() > 0 ? "stock-low" : "stock-out") %>">
                            <%= product.getStock() %>
                        </span>
                        <div class="stat-label">En stock</div>
                    </div>
                    <div class="stat-item">
                        <span class="stat-value">⭐ 4.8</span>
                        <div class="stat-label">Note moyenne</div>
                    </div>
                </div>

                <% if (product.getStock() > 0) { %>
                <div class="quantity-section">
                    <div class="quantity-label">Quantité</div>
                    <form method="post" action="<%=request.getContextPath()%>/cart" id="addToCartForm">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                        <div class="quantity-controls">
                            <button type="button" class="quantity-btn" onclick="decreaseQuantity()">-</button>
                            <input type="number" class="quantity-input" id="quantity" name="quantity"
                                   value="1" min="1" max="<%= product.getStock() %>" readonly>
                            <button type="button" class="quantity-btn" onclick="increaseQuantity()">+</button>
                        </div>
                    </form>
                </div>

                <button type="submit" form="addToCartForm" class="btn-add-cart">
                    🛒 Ajouter au panier
                </button>
                <% } else { %>
                <div class="out-of-stock-alert">
                    ⚠️ Produit en rupture de stock
                </div>
                <% } %>

                <a href="<%=request.getContextPath()%>/products" class="btn-back">
                    ← Retour aux produits
                </a>
            </div>
        </div>
    </div>
</div>

<script>
    function increaseQuantity() {
        const quantityInput = document.getElementById('quantity');
        const currentValue = parseInt(quantityInput.value);
        const maxValue = parseInt(quantityInput.getAttribute('max'));

        if (currentValue < maxValue) {
            quantityInput.value = currentValue + 1;
        }
    }

    function decreaseQuantity() {
        const quantityInput = document.getElementById('quantity');
        const currentValue = parseInt(quantityInput.value);
        const minValue = parseInt(quantityInput.getAttribute('min'));

        if (currentValue > minValue) {
            quantityInput.value = currentValue - 1;
        }
    }
</script>

<%@ include file="Layout/footer.jsp" %>