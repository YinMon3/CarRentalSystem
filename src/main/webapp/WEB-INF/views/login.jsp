<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In - GoRide</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="logo">GoRide</a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/register">Sign Up</a>
        </div>
    </nav>

    <div class="form-container">
        <h2>Welcome</h2>
        
        <c:if test="${param.error != null}">
            <div style="color: var(--accent-blue); margin-bottom: 1rem; text-align: center;">
                <p>Invalid email or password.</p>
            </div>
        </c:if>

        <c:if test="${param.logout != null}">
            <div style="color: #10b981; margin-bottom: 1rem; text-align: center;">
                <p>You have been logged out successfully.</p>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>Email Address</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>
            <!-- CSRF Token -->
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            
            <button type="submit" class="btn-primary">Sign In</button>
            <p style="text-align: center; margin-top: 1rem; color: var(--text-secondary);">
                Don't have an account? <a href="${pageContext.request.contextPath}/register" style="color: var(--text-primary);">Create one</a>
            </p>
        </form>
    </div>

</body>
</html>
