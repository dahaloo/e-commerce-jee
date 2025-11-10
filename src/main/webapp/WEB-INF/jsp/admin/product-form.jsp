<%@ page import="java.util.List" %>
<%@ page import="com.example.models.Product" %>
<%@ page import="com.example.models.Category" %>
<%@ include file="../Layout/header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Product product = (Product) request.getAttribute("product");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    boolean isEdit = product != null;
%>

<div class="container mt-4">
    <h2><%= isEdit ? "Modifier le Produit" : "Nouveau Produit" %></h2>

    <form method="post" action="<%=request.getContextPath()%>/admin/products" enctype="multipart/form-data">
        <input type="hidden" name="action" value="save">
        <% if (isEdit) { %>
        <input type="hidden" name="id" value="<%= product.getId() %>">
        <% } %>

        <div class="mb-3">
            <label for="name" class="form-label">Nom</label>
            <input type="text" class="form-control" id="name" name="name"
                   value="<%= isEdit ? product.getName() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea class="form-control" id="description" name="description" rows="3"><%= isEdit ? product.getDescription() : "" %></textarea>
        </div>

        <div class="mb-3">
            <label for="price" class="form-label">Prix</label>
            <input type="number" class="form-control" id="price" name="price" step="0.01"
                   value="<%= isEdit ? product.getPrice() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="stock" class="form-label">Stock</label>
            <input type="number" class="form-control" id="stock" name="stock"
                   value="<%= isEdit ? product.getStock() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="categoryId" class="form-label">Catégorie</label>
            <a href="<%=request.getContextPath()%>/admin/add-category" class="btn btn-sm btn-outline-primary">+ Ajouter une catégorie</a>
            <select class="form-control" id="categoryId" name="categoryId" required>
                <% for (Category category : categories) { %>
                <option value="<%= category.getId() %>"
                        <%= isEdit && product.getCategoryId() == category.getId() ? "selected" : "" %>>
                    <%= category.getName() %>
                </option>
                <% } %>
            </select>
        </div>

<%--        <div class="mb-3">--%>
<%--            <label for="imageUrl" class="form-label">URL de l'image</label>--%>
<%--            <input type="url" class="form-control" id="imageUrl" name="imageUrl" accept="image/*"--%>
<%--                   value="<%= isEdit ? (product.getImageUrl() != null ? product.getImageUrl() : "") : "" %>">--%>
<%--        </div>--%>

        <div class="mb-3">
            <label for="imageUrl" class="form-label">URL de l'image</label>
            <input type="file" name="imageFile" accept="image">
            <% if (isEdit && product.getImageUrl() !=null){ %>
            <input type="hidden" name="existingImageUrl" value="<%=product.getImageUrl() %>">
            <p>Image actuelle : <img src="<%= product.getImageUrl() %>" width="100"></p>
            <% }%>

        </div>

        <div class="mb-3">
            <button type="submit" class="btn btn-primary">Enregistrer</button>
            <a href="<%=request.getContextPath()%>/admin/products" class="btn btn-secondary">Annuler</a>
        </div>
    </form>
</div>

<%@ include file="../Layout/footer.jsp" %>