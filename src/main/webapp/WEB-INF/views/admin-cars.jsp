<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Cars - GoRide Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --color-bg: #090e24;
            --color-surface: #131a35;
            --color-primary: #3b82f6;
            --color-primary-hover: #2563eb;
            --color-accent: #10b981;
            --color-text-primary: #f8fafc;
            --color-text-secondary: #94a3b8;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            --font-family: 'Outfit', sans-serif;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: var(--font-family);
        }

        body {
            background-color: var(--color-bg);
            background-image: 
                radial-gradient(at 0% 0%, rgba(59, 130, 246, 0.12) 0px, transparent 55%),
                radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.05) 0px, transparent 50%);
            color: var(--color-text-primary);
            min-height: 100vh;
            display: flex;
        }

        /* Sidebar Styling */
        .sidebar {
            width: 280px;
            background: rgba(19, 26, 53, 0.9);
            backdrop-filter: blur(20px);
            border-right: 1px solid rgba(255, 255, 255, 0.05);
            padding: 2.5rem 1.5rem;
            display: flex;
            flex-direction: column;
            position: fixed;
            height: 100vh;
            left: 0;
            top: 0;
            z-index: 10;
        }

        .sidebar .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: #fff;
            text-decoration: none;
            margin-bottom: 3rem;
            display: block;
            text-align: center;
        }

        .sidebar .logo span {
            color: var(--color-primary);
        }

        .sidebar a {
            color: var(--color-text-secondary);
            font-weight: 500;
            text-decoration: none;
            padding: 0.85rem 1.25rem;
            border-radius: 12px;
            transition: var(--transition);
            margin-bottom: 0.5rem;
            display: block;
        }

        .sidebar a:hover {
            color: #fff;
            background: rgba(255, 255, 255, 0.03);
        }

        .sidebar a.active {
            color: #fff;
            background: var(--color-primary);
            box-shadow: 0 4px 14px rgba(59, 130, 246, 0.3);
        }

        .btn-logout-sidebar {
            background: transparent;
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--color-text-primary);
            padding: 0.75rem;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            width: 100%;
            transition: var(--transition);
            margin-top: auto;
        }

        .btn-logout-sidebar:hover {
            background: rgba(239, 68, 68, 0.1);
            border-color: rgba(239, 68, 68, 0.3);
            color: #ef4444;
        }

        /* Main Content Layout */
        .main-content {
            margin-left: 280px;
            padding: 3rem;
            width: calc(100% - 280px);
            min-height: 100vh;
        }

        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2.5rem;
        }

        .header-section h1 {
            font-size: 2.25rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .header-section p {
            color: var(--color-text-secondary);
            font-size: 1.1rem;
        }

        /* Panel & Table Styling */
        .panel {
            background: var(--color-surface);
            border: 1px solid rgba(255, 255, 255, 0.03);
            border-radius: 18px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        }

        .table-container {
            overflow-x: auto;
        }

        .custom-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .custom-table th {
            color: var(--color-text-secondary);
            font-weight: 500;
            font-size: 0.875rem;
            padding: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .custom-table td {
            padding: 1.25rem 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.02);
            font-size: 0.95rem;
        }

        .custom-table tr:hover td {
            background: rgba(255, 255, 255, 0.01);
        }

        .badge {
            display: inline-flex;
            align-items: center;
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .badge.success {
            background: rgba(16, 185, 129, 0.1);
            color: var(--color-accent);
        }

        .badge.rented {
            background: rgba(59, 130, 246, 0.1);
            color: var(--color-primary);
        }

        .badge.maintenance {
            background: rgba(245, 158, 11, 0.1);
            color: #f59e0b;
        }

        .btn-add {
            background: var(--color-primary);
            color: #fff;
            padding: 0.65rem 1.25rem;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            text-decoration: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
        }

        .btn-add:hover {
            background: var(--color-primary-hover);
            transform: translateY(-1px);
        }

        .btn-edit {
            background: rgba(255, 255, 255, 0.05);
            color: var(--color-text-primary);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 0.45rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.85rem;
            cursor: pointer;
            text-decoration: none;
            transition: var(--transition);
            display: inline-block;
            margin-right: 0.5rem;
        }

        .btn-edit:hover {
            background: rgba(255, 255, 255, 0.1);
        }

        .btn-delete {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.2);
            padding: 0.45rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.85rem;
            cursor: pointer;
            text-decoration: none;
            transition: var(--transition);
            display: inline-block;
        }

        .btn-delete:hover {
            background: rgba(239, 68, 68, 0.2);
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/" class="logo">
            Go<span>Ride</span> Admin
        </a>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/cars" class="active">Manage Cars</a>
        <a href="${pageContext.request.contextPath}/admin/users">Manage Users</a>
        <a href="${pageContext.request.contextPath}/admin/rentals">Manage Rentals</a>
        
        <form action="${pageContext.request.contextPath}/logout" method="post" style="margin-top: auto;">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn-logout-sidebar">Logout</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="header-section">
            <div>
                <h1>Manage Cars</h1>
                <p>Register, edit vehicle details, and monitor fleet status.</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/cars/add" class="btn-add">+ Add New Car</a>
        </div>

        <c:if test="${not empty error}">
            <div style="background-color: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.3); color: #ef4444; padding: 1rem 1.5rem; border-radius: 12px; margin-bottom: 2rem; display: flex; align-items: center; font-weight: 500;">
                <svg style="width: 20px; height: 20px; margin-right: 0.75rem; fill: currentColor;" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clip-rule="evenodd"></path></svg>
                ${error}
            </div>
        </c:if>
        <c:if test="${not empty message}">
            <div style="background-color: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: var(--color-accent); padding: 1rem 1.5rem; border-radius: 12px; margin-bottom: 2rem; display: flex; align-items: center; font-weight: 500;">
                <svg style="width: 20px; height: 20px; margin-right: 0.75rem; fill: currentColor;" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path></svg>
                ${message}
            </div>
        </c:if>

        <div class="panel">
            <div class="table-container">
                <table class="custom-table">
                    <thead>
                        <tr>
                            <th>Plate No</th>
                            <th>Brand & Model</th>
                            <th>Year</th>
                            <th>Rate/Day</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="car" items="${cars}">
                        <tr>
                            <td style="color: var(--color-text-secondary); font-weight: 500;">${car.plateNo}</td>
                            <td style="font-weight: 600;">${car.brand} ${car.model}</td>
                            <td>${car.year}</td>
                            <td style="color: var(--color-accent); font-weight: 600;">${car.rentalRate} MMK</td>
                            <td>
                                <c:choose>
                                    <c:when test="${car.status == 'Available'}">
                                        <span class="badge success">${car.status}</span>
                                    </c:when>
                                    <c:when test="${car.status == 'Rented'}">
                                        <span class="badge rented">${car.status}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge maintenance">${car.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/cars/edit/${car.carID}" class="btn-edit">Edit</a>
                                <a href="${pageContext.request.contextPath}/admin/cars/delete/${car.carID}" class="btn-delete" onclick="return confirm('Are you sure you want to delete this car?');">Delete</a>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>
