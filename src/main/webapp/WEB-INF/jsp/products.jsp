<%@ page import="java.util.List" %>
<%@ page import="com.example.models.Product" %>
<%@ page import="com.example.models.Category" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="Layout/header.jsp" %>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    String currentCategory = (String) request.getAttribute("currentCategory");
    String currentSearch = (String) request.getAttribute("currentSearch");
    List<Product> popularProducts = (List<Product>) request.getAttribute("popularProducts");
%>

<style>
    body {
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        background-color: #fafafa;
        color: #2c3e50;
    }

    .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 3rem 0;
        margin-bottom: 3rem;
    }

    .hero-content {
        text-align: center;
        color: white;
    }

    .hero-title {
        font-size: 2.5rem;
        font-weight: 600;
        margin-bottom: 1rem;
        opacity: 0.95;
    }

    .hero-subtitle {
        font-size: 1.1rem;
        opacity: 0.85;
        font-weight: 300;
    }

    .search-container {
        max-width: 500px;
        margin: 2rem auto 0;
    }

    .search-form {
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        border-radius: 50px;
        padding: 8px;
        display: flex;
        align-items: center;
    }

    .search-input {
        background: transparent;
        border: none;
        color: white;
        padding: 12px 20px;
        flex: 1;
        border-radius: 50px;
        font-size: 1rem;
    }

    .search-input::placeholder {
        color: rgba(255, 255, 255, 0.7);
    }

    .search-input:focus {
        outline: none;
        box-shadow: none;
    }

    .search-btn {
        background: rgba(255, 255, 255, 0.2);
        border: none;
        color: white;
        padding: 12px 24px;
        border-radius: 50px;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    .search-btn:hover {
        background: rgba(255, 255, 255, 0.3);
        color: white;
    }

    .popular-section {
        background: white;
        border-radius: 16px;
        padding: 2rem;
        margin-bottom: 3rem;
        box-shadow: 0 2px 20px rgba(0, 0, 0, 0.04);
    }

    .popular-title {
        font-size: 1.5rem;
        font-weight: 600;
        margin-bottom: 1.5rem;
        color: #2c3e50;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .popular-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 1.5rem;
    }

    .sidebar {
        background: white;
        border-radius: 16px;
        padding: 2rem;
        height: fit-content;
        box-shadow: 0 2px 20px rgba(0, 0, 0, 0.04);
        position: sticky;
        top: 2rem;
    }

    .sidebar-title {
        font-size: 1.25rem;
        font-weight: 600;
        margin-bottom: 1.5rem;
        color: #2c3e50;
    }

    .category-list {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .category-item {
        margin-bottom: 0.5rem;
    }

    .category-link {
        display: block;
        padding: 12px 16px;
        color: #6c757d;
        text-decoration: none;
        border-radius: 8px;
        transition: all 0.3s ease;
        font-weight: 500;
    }

    .category-link:hover {
        background: #f8f9fa;
        color: #495057;
        text-decoration: none;
    }

    .category-link.active {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }

    .products-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 2rem;
    }

    .product-card {
        background: white;
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 2px 20px rgba(0, 0, 0, 0.04);
        transition: all 0.3s ease;
        border: none;
    }

    .product-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 8px 40px rgba(0, 0, 0, 0.12);
    }

    .product-image {
        width: 100%;
        height: 220px;
        object-fit: cover;
        transition: transform 0.3s ease;
    }

    .product-card:hover .product-image {
        transform: scale(1.05);
    }

    .product-placeholder {
        height: 220px;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        color: #6c757d;
        font-style: italic;
    }

    .product-body {
        padding: 1.5rem;
    }

    .product-title {
        font-size: 1.25rem;
        font-weight: 600;
        margin-bottom: 0.5rem;
        color: #2c3e50;
    }

    .product-description {
        color: #6c757d;
        margin-bottom: 1rem;
        line-height: 1.5;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    .product-price {
        font-size: 1.5rem;
        font-weight: 700;
        color: #27ae60;
        margin-bottom: 0.5rem;
    }

    .product-stock {
        color: #6c757d;
        font-size: 0.9rem;
        margin-bottom: 1.5rem;
    }

    .product-actions {
        display: flex;
        gap: 0.75rem;
        align-items: center;
    }

    .btn-primary-custom {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        color: white;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 500;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-block;
    }

    .btn-primary-custom:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .btn-success-custom {
        background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%);
        border: none;
        color: white;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    .btn-success-custom:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 20px rgba(39, 174, 96, 0.4);
        color: white;
    }

    .btn-disabled {
        background: #e9ecef;
        color: #6c757d;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 500;
        cursor: not-allowed;
    }

    .main-content {
        background: white;
        border-radius: 16px;
        padding: 2rem;
        box-shadow: 0 2px 20px rgba(0, 0, 0, 0.04);
    }

    .section-title {
        font-size: 2rem;
        font-weight: 600;
        margin-bottom: 2rem;
        color: #2c3e50;
    }

    .popular-card {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 2px 15px rgba(0, 0, 0, 0.06);
        transition: all 0.3s ease;
    }

    .popular-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
    }

    .popular-image {
        width: 100%;
        height: 160px;
        object-fit: cover;
    }

    .popular-placeholder {
        height: 160px;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        color: #6c757d;
        font-style: italic;
        font-size: 0.9rem;
    }

    .popular-body {
        padding: 1rem;
    }

    .popular-title-card {
        font-size: 1rem;
        font-weight: 600;
        margin-bottom: 0.5rem;
        color: #2c3e50;
    }

    .popular-price {
        font-size: 1.25rem;
        font-weight: 700;
        color: #27ae60;
        margin-bottom: 1rem;
    }

    .btn-outline-custom {
        border: 2px solid #667eea;
        color: #667eea;
        background: transparent;
        padding: 8px 16px;
        border-radius: 6px;
        font-weight: 500;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-block;
        font-size: 0.9rem;
    }

    .btn-outline-custom:hover {
        background: #667eea;
        color: white;
        text-decoration: none;
    }

    @media (max-width: 768px) {
        .hero-title {
            font-size: 2rem;
        }

        .products-grid {
            grid-template-columns: 1fr;
        }

        .popular-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<!-- Hero Section -->
<div class="hero-section">
    <div class="container">
        <div class="hero-content">
            <h1 class="hero-title">Notre Collection</h1>
            <p class="hero-subtitle">Découvrez nos produits soigneusement sélectionnés</p>

            <div class="search-container">
                <form method="get" class="search-form">
                    <input type="text" name="search" class="search-input"
                           placeholder="Rechercher un produit..." value="<%= currentSearch != null ? currentSearch : "" %>">
                    <button type="submit" class="search-btn">Rechercher</button>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Popular Products Section -->
<% if (popularProducts != null && !popularProducts.isEmpty()) { %>
<div class="container">
    <div class="popular-section">
        <h2 class="popular-title">
            <span style="color: #e74c3c;">🔥</span>
            Produits populaires
        </h2>
        <div class="popular-grid">
            <% for (Product popular : popularProducts) { %>
            <div class="popular-card">
                <% if (popular.getImageUrl() != null && !popular.getImageUrl().isEmpty()) { %>
                <img src="<%= popular.getImageUrl() %>" class="popular-image" alt="<%= popular.getName() %>">
                <% } else { %>
                <div class="popular-placeholder">
                    <span>Pas d'image</span>
                </div>
                <% } %>
                <div class="popular-body">
                    <h6 class="popular-title-card"><%= popular.getName() %></h6>
                    <p class="popular-price"><%= String.format("%.2f", popular.getPrice()) %> Ar</p>
                    <a href="<%=request.getContextPath()%>/product-detail?id=<%= popular.getId() %>" class="btn-outline-custom">Voir détails</a>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</div>
<% } %>

<!-- Main Content -->
<div class="container">
    <div class="row">
        <!-- Sidebar -->
        <div class="col-lg-3 mb-4">
            <div class="sidebar">
                <h5 class="sidebar-title">Catégories</h5>
                <ul class="category-list">
                    <li class="category-item">
                        <a href="<%=request.getContextPath()%>/products"
                           class="category-link <%= currentCategory == null ? "active" : "" %>">
                            Toutes les catégories
                        </a>
                    </li>
                    <% for (Category category : categories) { %>
                    <li class="category-item">
                        <a href="<%=request.getContextPath()%>/products?category=<%= category.getId() %>"
                           class="category-link <%= String.valueOf(category.getId()).equals(currentCategory) ? "active" : "" %>">
                            <%= category.getName() %>
                        </a>
                    </li>
                    <% } %>
                </ul>
            </div>
        </div>

        <!-- Products Grid -->
        <div class="col-lg-9">
            <div class="main-content">
                <h2 class="section-title">Nos Produits</h2>

                <div class="products-grid">
                    <% for (Product product : products) { %>
                    <div class="product-card">
                        <% if (product.getImageUrl() != null && !product.getImageUrl().isEmpty()) { %>
                        <img src="<%= product.getImageUrl() %>" class="product-image" alt="<%= product.getName() %>">
                        <% } else { %>
                        <div class="product-placeholder">
                            <span>Pas d'image</span>
                        </div>
                        <% } %>
                        <div class="product-body">
                            <h5 class="product-title"><%= product.getName() %></h5>
                            <p class="product-description"><%= product.getDescription() %></p>
                            <div class="product-price"><%= String.format("%.2f", product.getPrice()) %> Ar</div>
                            <p class="product-stock">Stock: <%= product.getStock() %> unités</p>
                            <div class="product-actions">
                                <a href="<%=request.getContextPath()%>/product-detail?id=<%= product.getId() %>" class="btn-primary-custom">Voir détails</a>
                                <% if (product.getStock() > 0) { %>
                                <form method="post" action="<%=request.getContextPath()%>/cart" style="display: inline;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="<%= product.getId() %>">
                                    <input type="hidden" name="quantity" value="1">
                                    <button type="submit" class="btn-success-custom">Ajouter</button>
                                </form>
                                <% } else { %>
                                <button class="btn-disabled" disabled>Rupture de stock</button>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="Layout/footer.jsp" %>