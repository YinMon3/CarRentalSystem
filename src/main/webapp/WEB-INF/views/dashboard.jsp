<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard - GoRide</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --color-bg: #090e24;
            --color-surface: #131a35;
            --color-surface-hover: #1e264a;
            --color-primary: #3b82f6;
            --color-primary-hover: #2563eb;
            --color-accent: #10b981;
            --color-text-primary: #f8fafc;
            --color-text-secondary: #94a3b8;
            --border-glow: rgba(59, 130, 246, 0.2);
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
            overflow-x: hidden;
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

        /* Dashboard Container */
        .dashboard-container {
            max-width: 1400px;
            margin: 2.5rem auto;
            padding: 0 2rem;
            width: 100%;
            flex-grow: 1;
        }

        .dashboard-header {
            margin-bottom: 2.5rem;
        }

        .dashboard-header h1 {
            font-size: 2.25rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .dashboard-header p {
            color: var(--color-text-secondary);
            font-size: 1.1rem;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }

        .stat-card {
            background: var(--color-surface);
            border: 1px solid rgba(255, 255, 255, 0.03);
            border-radius: 16px;
            padding: 1.75rem;
            display: flex;
            align-items: center;
            gap: 1.5rem;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            border-color: rgba(59, 130, 246, 0.2);
            box-shadow: 0 10px 30px rgba(9, 14, 36, 0.3);
        }

        .stat-icon {
            width: 56px;
            height: 56px;
            border-radius: 12px;
            background: rgba(59, 130, 246, 0.1);
            color: var(--color-primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .stat-icon.green {
            background: rgba(16, 185, 129, 0.1);
            color: var(--color-accent);
        }

        .stat-info h3 {
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--color-text-secondary);
            margin-bottom: 0.25rem;
        }

        .stat-info .value {
            font-size: 1.75rem;
            font-weight: 700;
        }

        /* Main Section Grid */
        .main-grid {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 2rem;
            align-items: start;
        }

        @media (max-width: 1024px) {
            .main-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Card Panels */
        .panel {
            background: var(--color-surface);
            border: 1px solid rgba(255, 255, 255, 0.03);
            border-radius: 18px;
            padding: 2rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        }

        .panel-title {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            padding-bottom: 0.75rem;
        }

        /* Profile Details styling */
        .profile-list {
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .profile-item {
            display: flex;
            flex-direction: column;
            gap: 0.35rem;
        }

        .profile-label {
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--color-text-secondary);
        }

        .profile-value {
            font-size: 1.05rem;
            font-weight: 500;
            color: var(--color-text-primary);
        }

        /* Table Styling */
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

        .badge.warning {
            background: rgba(245, 158, 11, 0.1);
            color: #f59e0b;
        }

        .badge.danger {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
        }

        .badge.info {
            background: rgba(59, 130, 246, 0.1);
            color: var(--color-primary);
        }

        .btn-action {
            display: inline-block;
            background: var(--color-primary);
            color: #fff;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            font-weight: 600;
            text-align: center;
            transition: var(--transition);
            width: 100%;
            margin-top: 1.5rem;
        }

        .btn-action:hover {
            background: var(--color-primary-hover);
            transform: translateY(-2px);
        }

        .empty-state {
            text-align: center;
            padding: 3rem 1.5rem;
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
            <a href="${pageContext.request.contextPath}/dashboard" class="active">Dashboard</a>
            <a href="${pageContext.request.contextPath}/my-rentals">My Rentals</a>
            <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline;">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>

    <div class="dashboard-container">
        <div class="dashboard-header">
            <h1>Welcome, <c:out value="${customer.name != null ? customer.name : customer.username}" />!</h1>
            <p>Here is an overview of your account, rentals, and profile settings.</p>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">
                    🚗
                </div>
                <div class="stat-info">
                    <h3>Total Bookings</h3>
                    <div class="value"><c:out value="${totalRentals != null ? totalRentals : 0}"/></div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">
                    🛡️
                </div>
                <div class="stat-info">
                    <h3>Account Status</h3>
                    <div class="value"><span class="badge success">Active</span></div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    💳
                </div>
                <div class="stat-info">
                    <h3>Preferred Email</h3>
                    <div class="value" style="font-size: 1.1rem; word-break: break-all; margin-top: 0.35rem;"><c:out value="${customer.email}"/></div>
                </div>
            </div>
        </div>

        <div class="main-grid">
            <!-- Sidebar/Profile Panel -->
            <div class="panel">
                <div class="panel-title">
                    👤 Profile Details
                </div>
                <div class="profile-list">
                    <div class="profile-item">
                        <div class="profile-label">Full Name</div>
                        <div class="profile-value"><c:out value="${customer.name != null ? customer.name : 'N/A'}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">Username</div>
                        <div class="profile-value"><c:out value="${customer.username}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">Phone Number</div>
                        <div class="profile-value"><c:out value="${customer.phone != null ? customer.phone : 'N/A'}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">License Number</div>
                        <div class="profile-value"><c:out value="${customer.licenseNo != null ? customer.licenseNo : 'N/A'}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">NRC Card</div>
                        <div class="profile-value"><c:out value="${customer.nrc != null ? customer.nrc : 'N/A'}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">Age</div>
                        <div class="profile-value"><c:out value="${customer.age != null ? customer.age : 'N/A'}"/></div>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">Address</div>
                        <div class="profile-value"><c:out value="${customer.address != null ? customer.address : 'N/A'}"/></div>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/" class="btn-action">Browse Vehicles</a>
            </div>

            <!-- Booking/History Panel -->
            <div class="panel">
                <div class="panel-title">
                    📅 Recent Bookings
                </div>
                <div class="table-container">
                    <c:choose>
                        <c:when test="${not empty rentals}">
                            <table class="custom-table">
                                <thead>
                                    <tr>
                                        <th>Car</th>
                                        <th>Start Date</th>
                                        <th>End Date</th>
                                        <th>Cost</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="rental" items="${rentals}">
                                        <tr>
                                            <td style="font-weight: 600;"><c:out value="${rental.car.brand} ${rental.car.model}"/></td>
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
                                                          <span class="badge danger">Rejected</span>
                                                      </c:when>
                                                     <c:otherwise>
                                                         <span class="badge warning">Pending</span>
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
                                <p style="font-size: 2.5rem; margin-bottom: 1rem;">🚙</p>
                                <p>You haven't rented any cars yet.</p>
                                <p style="font-size: 0.9rem; margin-top: 0.5rem; color: var(--color-text-secondary);">Your rental history and status updates will appear here.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
