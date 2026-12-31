// main.js – Small UI utilities for GoRide

// Mobile navbar toggle (if you add a hamburger later)
function toggleNavbar() {
  const navLinks = document.querySelector('.nav-links');
  if (navLinks) {
    navLinks.classList.toggle('active');
  }
}

// Smooth scroll for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function (e) {
    const target = document.querySelector(this.getAttribute('href'));
    if (target) {
      e.preventDefault();
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });
});

// Simple client‑side validation for the registration form
function validateRegisterForm(event) {
  const form = event.target;
  const password = form.password.value;
  const email = form.email.value;
  const specialCharPattern = /[!@#$%^&*()_+\-=[\]{};':"\\|,.<>/?]/;

  if (password.length < 8 || !specialCharPattern.test(password)) {
    alert('Password must be at least 8 characters and include a special character.');
    event.preventDefault();
    return false;
  }

  if (!email.endsWith('@gmail.com')) {
    alert('Only @gmail.com addresses are allowed.');
    event.preventDefault();
    return false;
  }
  return true;
}

// Attach validation when DOM is ready
document.addEventListener('DOMContentLoaded', () => {
  const registerForm = document.querySelector('form[action$="/register"]');
  if (registerForm) {
    registerForm.addEventListener('submit', validateRegisterForm);
  }
});
