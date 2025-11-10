<%@ include file="Layout/header.jsp" %>

<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
  }

  /* Animated background elements */
  .bg-animation {
    position: absolute;
    width: 100%;
    height: 100%;
    overflow: hidden;
    z-index: 1;
  }

  .bg-animation::before {
    content: '';
    position: absolute;
    width: 200%;
    height: 200%;
    background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
    background-size: 50px 50px;
    animation: float 20s infinite linear;
  }

  @keyframes float {
    0% { transform: translateX(-50%) translateY(-50%) rotate(0deg); }
    100% { transform: translateX(-50%) translateY(-50%) rotate(360deg); }
  }

  /* Glassmorphism container */
  .auth-container {
    position: relative;
    z-index: 2;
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

  .auth-header p {
    color: rgba(255, 255, 255, 0.8);
    font-size: 1.1em;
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

  .form-options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
  }

  .remember-me {
    display: flex;
    align-items: center;
    color: rgba(255, 255, 255, 0.8);
    font-size: 0.9em;
  }

  .remember-me input {
    margin-right: 8px;
    width: auto;
  }

  .forgot-password {
    color: rgba(255, 255, 255, 0.8);
    text-decoration: none;
    font-size: 0.9em;
    transition: color 0.3s ease;
  }

  .forgot-password:hover {
    color: white;
  }

  .btn-login {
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

  .btn-login:hover {
    transform: translateY(-2px);
    box-shadow: 0 15px 35px rgba(255, 107, 107, 0.3);
  }

  .btn-login:active {
    transform: translateY(0);
  }

  .btn-login::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: left 0.5s;
  }

  .btn-login:hover::before {
    left: 100%;
  }

  .social-login {
    margin-top: 30px;
    text-align: center;
  }

  .social-login p {
    color: rgba(255, 255, 255, 0.7);
    margin-bottom: 20px;
    font-size: 0.9em;
  }

  .social-buttons {
    display: flex;
    gap: 15px;
    justify-content: center;
  }

  .social-btn {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.2em;
    color: white;
  }

  .social-btn.google {
    background: linear-gradient(45deg, #dd4b39, #ea4335);
  }

  .social-btn.facebook {
    background: linear-gradient(45deg, #3b5998, #4267b2);
  }

  .social-btn.twitter {
    background: linear-gradient(45deg, #1da1f2, #0d8bd9);
  }

  .social-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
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

  /* Error message styling */
  .error-message {
    background: rgba(255, 107, 107, 0.2);
    color: white;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 20px;
    border: 1px solid rgba(255, 107, 107, 0.3);
    text-align: center;
    animation: shake 0.5s ease-in-out;
  }

  @keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    75% { transform: translateX(5px); }
  }

  /* Responsive design */
  @media (max-width: 480px) {
    .auth-container {
      padding: 25px;
      margin: 20px;
    }

    .auth-header h1 {
      font-size: 2em;
    }

    .social-buttons {
      flex-direction: column;
      align-items: center;
    }
  }
</style>

<div class="bg-animation"></div>

<div class="auth-container">
  <div class="auth-header">
    <h1>Connexion</h1>
  </div>

  <% if (request.getAttribute("error") != null) { %>
  <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
  <% } %>
  <% if (request.getAttribute("success") != null) { %>
  <div class="alert alert-success"><%= request.getAttribute("success") %></div>
  <% } %>

  <form method="post">
    <div class="form-group">
      <label for="username">Nom d'utilisateur</label>
      <input type="text" name="username" placeholder="Entrez votre nom d'utilisateur" required>
    </div>

    <div class="form-group">
      <label for="password">Mot de passe</label>
      <input type="password" name="password" placeholder="Entrez votre mot de passe" required>
    </div>

    <button type="submit" class="btn-login">Se connecter</button>
  </form>

  <div class="signup-link">
    Pas encore de compte ? <a href="<%=request.getContextPath()%>/register" class="btn btn-link">S'inscrire</a>
  </div>
</div>
<script>
  // Animation des inputs au focus
  document.querySelectorAll('input').forEach(input => {
    input.addEventListener('focus', function() {
      this.parentElement.style.transform = 'scale(1.02)';
    });

    input.addEventListener('blur', function() {
      this.parentElement.style.transform = 'scale(1)';
    });
  });

  // Animation du bouton de connexion
  document.querySelector('.btn-login').addEventListener('click', function(e) {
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

  // Validation du formulaire
  document.querySelector('form').addEventListener('submit', function(e) {
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;

    if (username.length < 3) {
      e.preventDefault();
      alert('Le nom d\'utilisateur doit contenir au moins 3 caractères.');
      return;
    }

    if (password.length < 6) {
      e.preventDefault();
      alert('Le mot de passe doit contenir au moins 6 caractères.');
      return;
    }
  });
</script>

<%@ include file="Layout/footer.jsp" %>