<%@ page import="java.util.List" %>
<%@ page import="com.example.models.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="Layout/header.jsp" %>

<%
    List<Product> popularProducts = (List<Product>) request.getAttribute("popularProducts");
%>

<div class="container mt-5">
    <h2 class="mb-4 text-primary">🔥 Produits les plus populaires</h2>

    <div class="row">
        <% for (Product product : popularProducts) { %>
        <div class="col-md-4 mb-4">
            <div class="card">
                <% if (product.getImageUrl() != null && !product.getImageUrl().isEmpty()) { %>
                    <img src="<%= product.getImageUrl() %>" class="card-img-top" alt="<%= product.getName() %>" style="height: 200px; object-fit: cover;">
                <% } else { %>
                    <div class="card-img-top d-flex align-items-center justify-content-center" style="height: 200px; background-color: #f0f0f0;">
                        <span class="text-muted">Pas d'image</span>
                    </div>
                <% } %>
                <div class="card-body">
                    <h5 class="card-title"><%= product.getName() %></h5>
                    <p class="card-text"><strong><%= String.format("%.2f", product.getPrice()) %> €</strong></p>
                    <a href="<%=request.getContextPath()%>/product-detail?id=<%= product.getId() %>" class="btn btn-primary">Voir détails</a>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</div>

<%@ include file="Layout/footer.jsp" %>
