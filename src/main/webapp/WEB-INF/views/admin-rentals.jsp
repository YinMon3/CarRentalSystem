<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Rentals - GoRide Admin</title>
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

        .badge.info {
            background: rgba(59, 130, 246, 0.1);
            color: var(--color-primary);
        }

        .badge.warning {
            background: rgba(245, 158, 11, 0.1);
            color: #f59e0b;
        }

        .btn-action {
            background: var(--color-primary);
            color: #fff;
            padding: 0.45rem 1rem;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.85rem;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-action:hover {
            background: var(--color-primary-hover);
            transform: translateY(-1px);
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: var(--color-text-secondary);
        }

        /* Filter Tabs */
        .filter-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            padding-bottom: 1.25rem;
        }

        .filter-tab {
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid rgba(255, 255, 255, 0.05);
            color: var(--color-text-secondary);
            padding: 0.5rem 1.25rem;
            border-radius: 9999px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
        }

        .filter-tab:hover {
            color: #fff;
            border-color: rgba(255, 255, 255, 0.15);
            background: rgba(255, 255, 255, 0.04);
        }

        .filter-tab.active {
            background: var(--color-primary);
            border-color: var(--color-primary);
            color: #fff;
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.2);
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
        <a href="${pageContext.request.contextPath}/admin/cars">Manage Cars</a>
        <a href="${pageContext.request.contextPath}/admin/users">Manage Users</a>
        <a href="${pageContext.request.contextPath}/admin/rentals" class="active">Manage Rentals</a>
        
        <form action="${pageContext.request.contextPath}/logout" method="post" style="margin-top: auto;">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn-logout-sidebar">Logout</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="header-section">
            <h1>Manage Rentals</h1>
            <p>View client rental contracts, check transaction cost records, and process vehicle returns.</p>
        </div>

        <div class="panel">
            <div class="filter-tabs">
                <button class="filter-tab active" data-filter="all">All</button>
                <button class="filter-tab" data-filter="PENDING">Pending</button>
                <button class="filter-tab" data-filter="APPROVED">Active</button>
                <button class="filter-tab" data-filter="COMPLETED">Completed</button>
                <button class="filter-tab" data-filter="REJECTED">Rejected</button>
            </div>
            <div class="table-container">
                <c:choose>
                    <c:when test="${not empty rentals}">
                        <table class="custom-table">
                            <thead>
                                <tr>
                                    <th>Rental ID</th>
                                    <th>Customer</th>
                                    <th>Car Details</th>
                                    <th>Dates</th>
                                    <th>Total Cost</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="rental" items="${rentals}">
                                    <tr class="rental-row" data-status="${rental.status}">
                                        <td style="color: var(--color-text-secondary); font-weight: 500;">#<c:out value="${rental.rentalID}"/></td>
                                        <td style="font-weight: 600;"><c:out value="${rental.customer.name != null ? rental.customer.name : rental.customer.username}"/></td>
                                        <td><c:out value="${rental.car.brand} ${rental.car.model}"/> (<c:out value="${rental.car.plateNo}"/>)</td>
                                        <td><c:out value="${rental.startDate}"/> to <c:out value="${rental.endDate}"/></td>
                                        <td style="color: var(--color-accent); font-weight: 600;"><c:out value="${rental.totalCost}"/> MMK</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${rental.status == 'COMPLETED'}">
                                                     <span class="badge success">Completed</span>
                                                 </c:when>
                                                 <c:when test="${rental.status == 'APPROVED'}">
                                                     <span class="badge info">Approved</span>
                                                 </c:when>
                                                 <c:when test="${rental.status == 'REJECTED'}">
                                                     <span class="badge warning" style="background: rgba(239, 68, 68, 0.1); color: #ef4444;">Rejected</span>
                                                 </c:when>
                                                 <c:otherwise>
                                                     <span class="badge warning">Pending</span>
                                                 </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${rental.status == 'PENDING'}">
                                                    <div style="display: flex; gap: 8px;">
                                                        <form action="${pageContext.request.contextPath}/admin/rentals/approve/${rental.rentalID}" method="post" style="display:inline;">
                                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                            <button type="submit" class="btn-action" style="background: var(--color-accent);">Approve</button>
                                                        </form>
                                                        <form action="${pageContext.request.contextPath}/admin/rentals/reject/${rental.rentalID}" method="post" style="display:inline;">
                                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                            <button type="submit" class="btn-action" style="background: #ef4444;">Reject</button>
                                                        </form>
                                                    </div>
                                                </c:when>
                                                <c:when test="${rental.status == 'APPROVED'}">
                                                    <form action="${pageContext.request.contextPath}/admin/rentals/return/${rental.rentalID}" method="post" style="display:inline;">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="btn-action">Process Return</button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: var(--color-text-secondary); font-size: 0.9rem;">-</span>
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
                            <h3>No rentals registered</h3>
                            <p style="margin-top: 0.5rem;">Any customer car rental transaction records will display here.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const tabs = document.querySelectorAll('.filter-tab');
            const rows = document.querySelectorAll('.rental-row');

            tabs.forEach(tab => {
                tab.addEventListener('click', () => {
                    // Remove active class from all tabs
                    tabs.forEach(t => t.classList.remove('active'));
                    // Add active class to clicked tab
                    tab.classList.add('active');

                    const filter = tab.getAttribute('data-filter');

                    rows.forEach(row => {
                        const status = row.getAttribute('data-status');
                        if (filter === 'all' || status === filter) {
                            row.style.display = '';
                        } else {
                            row.style.display = 'none';
                        }
                    });
                });
            });
        });
    </script>
</body>
</html>
