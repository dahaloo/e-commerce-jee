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