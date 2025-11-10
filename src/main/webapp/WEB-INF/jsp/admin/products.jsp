<%@ page import="java.util.List" %>
<%@ page import="com.example.models.Product" %>
<%@ include file="../Layout/header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
  List<Product> products = (List<Product>) request.getAttribute("products");
%>





<div class="container mt-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Gestion des Produits</h2>
    <a href="<%=request.getContextPath()%>/admin/products?action=new" class="btn btn-primary">Nouveau Produit</a>
  </div>

  <div class="table-responsive">
    <table class="table table-striped">
      <thead>
      <tr>
        <th>ID</th>
        <th>Nom</th>
        <th>Prix</th>
        <th>Stock</th>
        <th>Actions</th>
      </tr>
      </thead>
      <tbody>
      <% for (Product product : products) { %>
      <tr>
        <td><%= product.getId() %></td>
        <td><%= product.getName() %></td>
        <td><%= String.format("%.2f", product.getPrice()) %> €</td>
        <td><%= product.getStock() %></td>
        <td>
          <a href="<%=request.getContextPath()%>/admin/products?action=edit&id=<%= product.getId() %>"
             class="btn btn-sm btn-warning">Modifier</a>
          <a href="<%=request.getContextPath()%>/admin/products?action=delete&id=<%= product.getId() %>"

             class="btn btn-sm btn-danger" onclick="return confirm('Etes-vous sur de vouloir supprimer ce produit ?');">Supprimer</a>
        </td>
      </tr>
      <% } %>
      </tbody>
    </table>
  </div>
</div>

<%@ include file="../Layout/footer.jsp" %>