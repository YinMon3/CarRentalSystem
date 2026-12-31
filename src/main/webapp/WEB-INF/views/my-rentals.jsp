<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Rentals - GoRide</title>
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
                radial-gradient(at 0% 0%, rgba(59, 130, 246, 0.15) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.08) 0px, transparent 50%);
            color: var(--color-text-primary);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar Styling */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.25rem 3rem;
            background: rgba(19, 26, 53, 0.7);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar .logo {
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: -0.025em;
            color: #fff;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .navbar .logo span {
            color: var(--color-primary);
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 2rem;
        }

        .nav-links a {
            color: var(--color-text-secondary);
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
        }

        .nav-links a:hover {
            color: var(--color-text-primary);
        }

        .nav-links a.active {
            color: var(--color-primary);
        }

        .btn-logout {
            background: transparent;
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--color-text-primary);
            padding: 0.5rem 1.25rem;
            border-radius: 9999px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-logout:hover {
            background: rgba(239, 68, 68, 0.1);
            border-color: rgba(239, 68, 68, 0.3);
            color: #ef4444;
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 2rem;
            width: 100%;
            flex-grow: 1;
        }

        .header {
            margin-bottom: 2.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 2.25rem;
            font-weight: 700;
        }

        .btn-browse {
            display: inline-block;
            background: var(--color-primary);
            color: #fff;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: var(--transition);
        }

        .btn-browse:hover {
            background: var(--color-primary-hover);
            transform: translateY(-2px);
        }

        /* Panel & Table */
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

        .badge.info {
            background: rgba(59, 130, 246, 0.1);
            color: var(--color-primary);
        }

        .badge.warning {
            background: rgba(245, 158, 11, 0.1);
            color: #f59e0b;
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: var(--color-text-secondary);
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="logo">
            Go<span>Ride</span>
        </a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/my-rentals" class="active">My Rentals</a>
            <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline;">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>

    <div class="container">
        <div class="header">
            <div>
                <h1>My Rental History</h1>
                <p style="color: var(--color-text-secondary); margin-top: 0.25rem;">View and track all your active and past vehicle rentals.</p>
            </div>
            <a href="${pageContext.request.contextPath}/" class="btn-browse">Rent a New Car</a>
        </div>

        <div class="panel">
            <div class="table-container">
                <c:choose>
                    <c:when test="${not empty rentals}">
                        <table class="custom-table">
                            <thead>
                                <tr>
                                    <th>Rental ID</th>
                                    <th>Vehicle Details</th>
                                    <th>Start Date</th>
                                    <th>End Date</th>
                                    <th>Total Cost</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="rental" items="${rentals}">
                                    <tr>
                                        <td style="color: var(--color-text-secondary); font-weight: 500;">#<c:out value="${rental.rentalID}"/></td>
                                        <td style="font-weight: 600;"><c:out value="${rental.car.brand} ${rental.car.model}"/> (<c:out value="${rental.car.plateNo}"/>)</td>
                                        <td><c:out value="${rental.startDate}"/></td>
                                        <td><c:out value="${rental.endDate}"/></td>
                                        <td style="color: var(--color-accent); font-weight: 600;"><c:out value="${rental.totalCost}"/> MMK</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${rental.status == 'COMPLETED'}">
                                                    <span class="badge success">Completed</span>
                                                </c:when>
                                                <c:when test="${rental.status == 'APPROVED'}">
                                                    <span class="badge info">Active</span>
                                                </c:when>
                                                <c:when test="${rental.status == 'REJECTED'}">
                                                    <span class="badge warning" style="background: rgba(239, 68, 68, 0.1); color: #ef4444;">Rejected</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge warning">Pending Approval</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <p style="font-size: 3rem; margin-bottom: 1rem;">📋</p>
                            <h3>No rentals found</h3>
                            <p style="margin-top: 0.5rem;">When you reserve a car, your rental transaction records will display here.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

</body>
</html>
