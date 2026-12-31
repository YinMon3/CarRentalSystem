<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Form - GoRide Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

<div class="layout-container">
    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/" class="logo" style="margin-bottom: 2rem; padding: 0 1rem;">GoRide Admin</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/cars">Manage Cars</a>
        <a href="${pageContext.request.contextPath}/admin/users" class="active">Manage Users</a>
        <a href="${pageContext.request.contextPath}/admin/rentals">Manage Rentals</a>
        <form action="${pageContext.request.contextPath}/logout" method="post" style="margin-top: auto; padding: 1rem;">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn-secondary" style="width: 100%;">Logout</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h2>User Details</h2>
        <div class="form-container" style="margin: 2rem 0; max-width: 600px;">
            <form action="${pageContext.request.contextPath}/admin/users/save" method="post">
                <input type="hidden" name="customerID" value="${user.customerID}" />
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" value="${user.username}" required>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" value="${user.email}" required>
                </div>
                <div class="form-group">
                    <label>Password (Encrypted string will be shown if editing)</label>
                    <input type="text" name="password" value="${user.password}" required>
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="${user.name}">
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="phone" value="${user.phone}">
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="address" value="${user.address}">
                </div>
                <div class="form-group">
                    <label>License No</label>
                    <input type="text" name="licenseNo" value="${user.licenseNo}">
                </div>
                
                <button type="submit" class="btn-primary">Save User</button>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn-secondary" style="display:inline-block; margin-top:1rem; text-align:center; width:100%; box-sizing:border-box;">Cancel</a>
            </form>
        </div>
    </div>
</div>

</body>
</html>
