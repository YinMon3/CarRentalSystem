<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car Rental - Drive the journey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="logo">Go<span>Ride</span></a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <c:choose>
                <c:when test="${not empty pageContext.request.userPrincipal}">
                    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/my-rentals">My Rentals</a>
                    <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline;">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        <button type="submit" class="btn-logout" style="background:transparent; border:1px solid rgba(13, 130, 246, 0.3); color:var(--color-primary); padding:0.5rem 1.25rem; border-radius:9999px; font-weight:600; cursor:pointer; transition:all 0.3s ease;">Logout</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn-primary">Sign In</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <section class="hero">
        <p style="color: var(--text-secondary);">Premium cars. Anywhere you go.</p>
        <h1>Drive the journey.<br><span>Own the moment.</span></h1>
        <p>Rent the perfect car for any trip. Fast booking. No hidden fees.</p>
    </section>

    <section class="fleet-section" id="cars">
        <h2>Choose your ride</h2>
        
        <!-- Category Filters -->
        <div class="category-filters">
            <a href="${pageContext.request.contextPath}/?brand=All#cars" class="category-pill ${selectedBrand == 'All' || empty selectedBrand ? 'active' : ''}">All Brands</a>
            <c:forEach var="br" items="${brands}">
                <a href="${pageContext.request.contextPath}/?brand=${br}#cars" class="category-pill ${selectedBrand == br ? 'active' : ''}">${br}</a>
            </c:forEach>
        </div>

        <div class="grid">
            <c:forEach var="car" items="${cars}">
            <div class="card">
                <c:choose>
                    <c:when test="${car.imageValid}">
                        <img src="${pageContext.request.contextPath}${car.resolvedImageUrl}" alt="${car.brand} ${car.model}" />
                    </c:when>
                    <c:otherwise>
                        <!-- Do not render image elements if file is missing -->
                    </c:otherwise>
                </c:choose>
                
                <h3>${car.brand} ${car.model}</h3>
                <p>${car.year} | ${car.seats} Seats</p>
                <h2 style="color: var(--accent-blue);">
                    <span>${car.rentalRate}</span> 
                    <span style="font-size:1rem; color:var(--text-secondary);">MMK / day</span>
                </h2>
                <c:choose>
                    <c:when test="${car.status == 'Available'}">
                        <a href="${pageContext.request.contextPath}/book-car?carId=${car.carID}" class="btn-primary" style="display: block; margin-top: 1rem; text-align: center;">Reserve</a>
                    </c:when>
                    <c:when test="${car.status == 'Rented'}">
                        <button class="btn-primary" disabled style="display: block; margin-top: 1rem; width: 100%; background-color: #f59e0b; cursor: not-allowed; text-align: center; opacity: 0.8;">Rented</button>
                    </c:when>
                    <c:otherwise>
                        <button class="btn-primary" disabled style="display: block; margin-top: 1rem; width: 100%; background-color: #ef4444; cursor: not-allowed; text-align: center; opacity: 0.8;">Maintenance</button>
                    </c:otherwise>
                </c:choose>
            </div>
            </c:forEach>
        </div>
    </section>

</body>
</html>
