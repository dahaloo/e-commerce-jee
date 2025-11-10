<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="Layout/header.jsp" %>

<style>
  body {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  }

  .auth-container {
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

  .btn-register {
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

  .btn-register:hover {
    transform: translateY(-2px);
    box-shadow: 0 15px 35px rgba(255, 107, 107, 0.3);
  }

  .btn-register:active {
    transform: translateY(0);
  }

  .btn-register::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: left 0.5s;
  }

  .btn-register:hover::before {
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

  @keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    75% { transform: translateX(5px); }
  }

</style>

<div class="d-flex justify-content-center align-items-center" style="min-height: 80vh;">
  <div class="auth-container">
    <div class="auth-header">
      <h1>Créer un compte</h1>
    </div>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
    <% } %>

    <form method="post">
      <div class="form-group">
        <label for="username">Nom d'utilisateur</label>
        <input type="text" id="username" name="username" placeholder="ex: toavina97" required>
      </div>

      <div class="form-group">
        <label for="email">Adresse e-mail</label>
        <input type="email" id="email" name="email" placeholder="ex: moi@email.com" required>
      </div>

      <div class="form-group">
        <label for="password">Mot de passe</label>
        <input type="password" id="password" name="password" placeholder="Au moins 6 caractères" required>
      </div>
<%--      <div id="password-requirements" style="color: white; font-size: 0.9em; margin-top: 0.5rem;">--%>
<%--        <p>Votre mot de passe doit contenir :</p>--%>
<%--        <ul style="list-style:none; padding-left:0;">--%>
<%--          <li id="length" style="color: red;">&#10060; Au moins 8 caractères</li>--%>
<%--          <li id="uppercase" style="color: red;">&#10060; Une lettre majuscule</li>--%>
<%--          <li id="lowercase" style="color: red;">&#10060; Une lettre minuscule</li>--%>
<%--          <li id="number" style="color: red;">&#10060; Un chiffre</li>--%>
<%--          <li id="special" style="color: red;">&#10060; Un caractère spécial (@$!%*?&.)</li>--%>
<%--        </ul>--%>
<%--      </div>--%>


      <button type="submit" class="btn-register">S'inscrire</button>

      <div class="signup-link">
        Déjà inscrit ? <a href="<%=request.getContextPath()%>/login">Se connecter</a>
      </div>
    </form>
  </div>
</div>

<%@ include file="Layout/footer.jsp" %>

<script>
  // Animation au focus sur les inputs
  document.querySelectorAll('input').forEach(input => {
    input.addEventListener('focus', function() {
      this.parentElement.style.transform = 'scale(1.02)';
    });
    input.addEventListener('blur', function() {
      this.parentElement.style.transform = 'scale(1)';
    });
  });

  // Animation ripple sur le bouton
  document.querySelector('.btn-register').addEventListener('click', function(e) {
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
</script>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    const passwordInput = document.getElementById("password");

    const requirements = {
      length: document.getElementById("length"),
      uppercase: document.getElementById("uppercase"),
      lowercase: document.getElementById("lowercase"),
      number: document.getElementById("number"),
      special: document.getElementById("special"),
    };

    passwordInput.addEventListener("input", function () {
      const val = passwordInput.value;

      // Vérifications
      requirements.length.style.color = val.length >= 8 ? "lightgreen" : "red";
      requirements.length.innerHTML = val.length >= 8 ? "✔️ Au moins 8 caractères" : "❌ Au moins 8 caractères";

      requirements.uppercase.style.color = /[A-Z]/.test(val) ? "lightgreen" : "red";
      requirements.uppercase.innerHTML = /[A-Z]/.test(val) ? "✔️ Une lettre majuscule" : "❌ Une lettre majuscule";

      requirements.lowercase.style.color = /[a-z]/.test(val) ? "lightgreen" : "red";
      requirements.lowercase.innerHTML = /[a-z]/.test(val) ? "✔️ Une lettre minuscule" : "❌ Une lettre minuscule";

      requirements.number.style.color = /\d/.test(val) ? "lightgreen" : "red";
      requirements.number.innerHTML = /\d/.test(val) ? "✔️ Un chiffre" : "❌ Un chiffre";

      requirements.special.style.color = /[@$!%*?&.]/.test(val) ? "lightgreen" : "red";
      requirements.special.innerHTML = /[@$!%*?&.]/.test(val) ? "✔️ Un caractère spécial (@$!%*?&.)" : "❌ Un caractère spécial (@$!%*?&.)";
    });

    // Validation finale au submit
    const form = document.querySelector("form");
    form.addEventListener("submit", function (e) {
      const val = passwordInput.value;
      const isValid =
              val.length >= 8 &&
              /[A-Z]/.test(val) &&
              /[a-z]/.test(val) &&
              /\d/.test(val) &&
              /[@$!%*?&.]/.test(val);

      if (!isValid) {
        e.preventDefault();
        alert("Votre mot de passe ne respecte pas les critères requis.");
      }
    });
  });
</script>

