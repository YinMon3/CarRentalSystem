<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - GoRide</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --color-bg: #090e24;
            --color-surface: #131a35;
            --color-primary: #3b82f6;
            --color-primary-hover: #2563eb;
            --color-accent: #10b981;
            --color-accent-orange: #f59e0b;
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

        /* Grid and Card Styling */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 1.5rem;
            margin-top: 1rem;
        }

        .card {
            background: var(--color-surface);
            border: 1px solid rgba(255, 255, 255, 0.03);
            border-radius: 18px;
            padding: 2.25rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 160px;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
            border-color: rgba(59, 130, 246, 0.15);
        }

        .card h3 {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--color-text-secondary);
            margin-bottom: 1rem;
        }

        .card h1 {
            font-size: 2.75rem;
            font-weight: 700;
        }

        .card.card-full-width {
            grid-column: 1 / -1;
            background: linear-gradient(135deg, var(--color-surface) 0%, #112547 100%);
            border: 1px solid rgba(16, 185, 129, 0.2);
            position: relative;
            overflow: hidden;
        }

        .card.card-full-width::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 350px;
            height: 350px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.08) 0%, transparent 70%);
            pointer-events: none;
        }

        .revenue-value {
            color: var(--color-accent) !important;
            font-size: 3.5rem !important;
            font-weight: 800;
            text-shadow: 0 0 20px rgba(16, 185, 129, 0.15);
            margin-top: 0.5rem;
        }

        .currency {
            font-size: 1.5rem;
            color: var(--color-text-secondary);
            font-weight: 500;
            margin-left: 0.5rem;
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/" class="logo">
            Go<span>Ride</span> Admin
        </a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/cars">Manage Cars</a>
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
            <h1>Dashboard Overview</h1>
            <p>Welcome to the GoRide Admin console. Here is the operational summary.</p>
        </div>
        
        <div class="grid">
            <div class="card">
                <h3>Total Vehicles</h3>
                <h1 style="color: var(--color-primary);"><c:out value="${totalVehicles}"/></h1>
            </div>
            <div class="card">
                <h3>Active Rentals</h3>
                <h1 style="color: var(--color-accent);"><c:out value="${activeRentals}"/></h1>
            </div>
            <div class="card">
                <h3>Pending Returns</h3>
                <h1 style="color: var(--color-accent-orange);"><c:out value="${pendingReturns}"/></h1>
            </div>
            <div class="card card-full-width">
                <h3>Revenue (This Month)</h3>
                <h1 class="revenue-value"><c:out value="${totalRevenue}"/> <span class="currency">MMK</span></h1>
            </div>
        </div>
    </div>

</body>
</html>
