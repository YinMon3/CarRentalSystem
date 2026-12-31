<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - GoRide</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="logo">GoRide</a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/login">Sign In</a>
        </div>
    </nav>

    <div class="form-container">
        <h2>Create Account</h2>
        <c:if test="${not empty error}">
        <div style="color: var(--accent-blue); margin-bottom: 1rem; text-align: center;">
            <p>${error}</p>
        </div>
        </c:if>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" pattern=".+@gmail\.com" title="Please provide a @gmail.com address" placeholder="example@gmail.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" pattern="^(?=.*[!@#$%^&*()-+=]).{8,}$" title="Minimum 8 characters and at least 1 special character" required>
            </div>
            <!-- CSRF Token for Spring Security -->
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            
            <button type="submit" class="btn-primary">Register</button>
        </form>
    </div>

</body>
</html>
