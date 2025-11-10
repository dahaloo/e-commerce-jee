<%@ include file="../Layout/header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<div class="container mt-4">
    <h2>Ajouter une Nouvelle Catégorie</h2>

    <% if ("true".equals(request.getParameter("success"))) { %>
    <div class="alert alert-success">Catégorie ajoutée avec succès !</div>
    <% } %>

    <form method="post" action="<%=request.getContextPath()%>/admin/add-category">
        <input type="hidden" name="redirect" value="/admin/products?action=new">
        <div class="mb-3">
            <label for="name" class="form-label">Nom de la catégorie</label>
            <input type="text" class="form-control" id="name" name="name" required>
        </div>

        <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea class="form-control" id="description" name="description"></textarea>
        </div>

        <button type="submit" class="btn btn-primary">Ajouter</button>
    </form>
</div>

<%@ include file="../Layout/footer.jsp" %>
