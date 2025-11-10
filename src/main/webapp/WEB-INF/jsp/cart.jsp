<%@ page import="java.util.List" %>
<%@ page import="com.example.models.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="Layout/header.jsp" %>

<%
    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    Double cartTotal = (Double) request.getAttribute("cartTotal");
%>

<style>
    .cart-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 2rem;
    }

    .cart-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 2rem;
        border-radius: 15px;
        margin-bottom: 2rem;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    }

    .cart-header h2 {
        margin: 0;
        font-size: 2.5rem;
        font-weight: 300;
        text-align: center;
    }

    .empty-cart {
        text-align: center;
        padding: 4rem 2rem;
        background: #f8f9fa;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.05);
    }

    .empty-cart-icon {
        font-size: 4rem;
        color: #6c757d;
        margin-bottom: 1rem;
    }

    .cart-table {
        background: white;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        margin-bottom: 2rem;
    }

    .cart-table table {
        margin: 0;
    }

    .cart-table thead {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    }

    .cart-table thead th {
        border: none;
        padding: 1.5rem 1rem;
        font-weight: 600;
        color: #495057;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        font-size: 0.9rem;
    }

    .cart-table tbody tr {
        transition: all 0.3s ease;
    }

    .cart-table tbody tr:hover {
        background-color: #f8f9fa;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    .cart-table tbody td {
        padding: 1.5rem 1rem;
        border-top: 1px solid #e9ecef;
        vertical-align: middle;
    }

    .product-name {
        font-weight: 600;
        color: #495057;
        font-size: 1.1rem;
    }

    .price {
        font-size: 1.1rem;
        font-weight: 600;
        color: #28a745;
    }

    .quantity-form {
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .quantity-input {
        width: 70px;
        text-align: center;
        border: 2px solid #e9ecef;
        border-radius: 8px;
        padding: 0.5rem;
        font-weight: 600;
    }

    .quantity-input:focus {
        border-color: #667eea;
        outline: none;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .btn-update {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        color: white;
        padding: 0.5rem 1rem;
        border-radius: 8px;
        font-size: 0.9rem;
        font-weight: 600;
        transition: all 0.3s ease;
    }

    .btn-update:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
    }

    .btn-remove {
        background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
        border: none;
        color: white;
        padding: 0.5rem 1rem;
        border-radius: 8px;
        font-size: 0.9rem;
        font-weight: 600;
        transition: all 0.3s ease;
    }

    .btn-remove:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
    }

    .cart-total {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        padding: 1.5rem;
        font-size: 1.3rem;
        font-weight: 700;
        color: #495057;
    }

    .cart-actions {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 2rem;
        background: white;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        margin-top: 2rem;
    }

    .btn-continue {
        background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
        border: none;
        color: white;
        padding: 1rem 2rem;
        border-radius: 10px;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.3s ease;
        display: inline-block;
    }

    .btn-continue:hover {
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(108, 117, 125, 0.4);
    }

    .btn-clear {
        background: linear-gradient(135deg, #ffc107 0%, #ffb300 100%);
        border: none;
        color: #212529;
        padding: 1rem 2rem;
        border-radius: 10px;
        font-weight: 600;
        margin-right: 1rem;
        transition: all 0.3s ease;
    }

    .btn-clear:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(255, 193, 7, 0.4);
    }

    .btn-order {
        background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        border: none;
        color: white;
        padding: 1rem 2rem;
        border-radius: 10px;
        font-weight: 600;
        transition: all 0.3s ease;
        font-size: 1.1rem;
    }

    .btn-order:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
    }

    .action-buttons {
        display: flex;
        gap: 1rem;
    }

    @media (max-width: 768px) {
        .cart-actions {
            flex-direction: column;
            gap: 1rem;
        }

        .action-buttons {
            width: 100%;
            justify-content: center;
        }

        .btn-continue {
            width: 100%;
            text-align: center;
        }
    }
</style>

<div class="cart-container">
    <div class="cart-header">
        <h2>🛒 Mon Panier</h2>
    </div>

    <% if (cartItems == null || cartItems.isEmpty()) { %>
    <div class="empty-cart">
        <div class="empty-cart-icon">🛍️</div>
        <h3>Votre panier est vide</h3>
        <p class="text-muted mb-4">Découvrez nos produits et ajoutez-les à votre panier</p>
        <a href="<%=request.getContextPath()%>/products" class="btn btn-continue">
            Découvrir nos produits
        </a>
    </div>
    <% } else { %>
    <div class="cart-table">
        <table class="table">
            <thead>
            <tr>
                <th>Produit</th>
                <th>Prix unitaire</th>
                <th>Quantité</th>
                <th>Sous-total</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% for (CartItem item : cartItems) { %>
            <tr>
                <td>
                    <div class="product-name"><%= item.getProductName() %></div>
                </td>
                <td>
                    <div class="price"><%= String.format("%.2f", item.getPrice()) %> €</div>
                </td>
                <td>
                    <input type="number"
                           value="<%= item.getQuantity() %>"
                           min="1"
                           class="form-control quantity-input"
                           data-product-id="<%= item.getProductId() %>"
                           style="width: 80px;">
                </td>
                <td>
                    <div class="price" data-product-id="<%= item.getProductId() %>"><%= String.format("%.2f", item.getSubTotal()) %> €</div>
                </td>
                <td>
                    <form method="post" action="<%=request.getContextPath()%>/cart" class="d-inline">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="productId" value="<%= item.getProductId() %>">
                        <button type="submit" class="btn-remove">Supprimer</button>
                    </form>
                </td>
            </tr>
            <% } %>
            </tbody>
            <tfoot>
            <tr class="cart-total">
                <td colspan="3"><strong>Total</strong></td>
                <td id="cart-total"><strong><%= String.format("%.2f", cartTotal) %> €</strong></td>
                <td></td>
            </tr>
            </tfoot>
        </table>
    </div>

    <div class="cart-actions">
        <a href="<%=request.getContextPath()%>/products" class="btn-continue">
            ← Continuer mes achats
        </a>
        <div class="action-buttons">
            <form method="post" action="<%=request.getContextPath()%>/cart" class="d-inline">
                <input type="hidden" name="action" value="clear">
                <button type="submit" class="btn-clear">🗑️ Vider le panier</button>
            </form>
            <form method="post" action="<%=request.getContextPath()%>/order" class="d-inline">
                <button type="submit" class="btn-order">✨ Passer la commande</button>
            </form>
        </div>
    </div>
    <% } %>
</div>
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
                }).then(() => {
                    location.reload(); // recharge pour mettre à jour le total et le sous-total
                }).catch(error => {
                    console.error("Erreur de mise à jour du panier :", error);
                });
            });
        });
    });
</script>


<%@ include file="Layout/footer.jsp" %>