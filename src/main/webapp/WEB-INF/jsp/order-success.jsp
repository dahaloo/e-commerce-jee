<%--
  Created by IntelliJ IDEA.
  User: DAHALOO
  Date: 13/07/2025
  Time: 16:41
  To change this template use File | Settings | File Templates.
--%>
<!-- WEB-INF/jsp/order-success.jsp -->
<%@ include file="Layout/header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="container mt-5">
    <h2>Commande réussie 🎉</h2>
    <p>Merci pour votre achat. Votre commande a été enregistrée.</p>
    <a href="<%=request.getContextPath()%>/products" class="btn btn-primary">Retour à la boutique</a>
</div>
<%@ include file="Layout/footer.jsp" %>
