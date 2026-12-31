<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car Form - GoRide Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

<div class="layout-container">
    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/" class="logo" style="margin-bottom: 2rem; padding: 0 1rem;">GoRide Admin</a>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/cars" class="active">Manage Cars</a>
        <a href="${pageContext.request.contextPath}/admin/users">Manage Users</a>
        <a href="${pageContext.request.contextPath}/admin/rentals">Manage Rentals</a>
        <form action="${pageContext.request.contextPath}/logout" method="post" style="margin-top: auto; padding: 1rem;">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn-secondary" style="width: 100%;">Logout</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h2>Car Details</h2>
        <div class="form-container" style="margin: 2rem 0; max-width: 600px;">
            <form action="${pageContext.request.contextPath}/admin/cars/save" method="post">
                <input type="hidden" name="carID" value="${car.carID}" />
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="form-group">
                    <label>Plate No</label>
                    <input type="text" name="plateNo" value="${car.plateNo}" required>
                </div>
                <div class="form-group">
                    <label>Brand</label>
                    <input type="text" name="brand" value="${car.brand}" required>
                </div>
                <div class="form-group">
                    <label>Model</label>
                    <input type="text" name="model" value="${car.model}" required>
                </div>
                <div class="form-group">
                    <label>Year</label>
                    <input type="number" name="year" value="${car.year}" required>
                </div>
                <div class="form-group">
                    <label>Seats</label>
                    <input type="number" name="seats" value="${car.seats}" required>
                </div>
                <div class="form-group">
                    <label>Rental Rate (MMK / day)</label>
                    <input type="number" step="0.01" name="rentalRate" value="${car.rentalRate}" required>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select name="status" style="width: 100%; padding: 0.8rem; background-color: var(--bg-dark); border: 1px solid var(--text-secondary); border-radius: 8px; color: var(--text-primary);">
                        <option value="Available" ${car.status == 'Available' ? 'selected' : ''}>Available</option>
                        <option value="Rented" ${car.status == 'Rented' ? 'selected' : ''}>Rented</option>
                        <option value="Maintenance" ${car.status == 'Maintenance' ? 'selected' : ''}>Maintenance</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Image URL (e.g., /images/Honda/honda-fit2013.jpg)</label>
                    <input type="text" name="imageUrl" id="imageUrlInput" value="${car.imageUrl}" placeholder="/images/Honda/honda-fit2013.jpg" oninput="previewImage(this.value)" required>
                    
                    <div id="imagePreviewContainer" style="margin-top: 1rem; text-align: center; display: none;">
                        <p style="color: var(--text-secondary); font-size: 0.9rem; margin-bottom: 0.5rem;">Image Preview:</p>
                        <img id="imagePreview" src="" style="max-width: 100%; height: 150px; object-fit: cover; border-radius: 8px; border: 1px solid rgba(255, 255, 255, 0.1);" />
                    </div>
                </div>

                <button type="submit" class="btn-primary">Save Car</button>
                <a href="${pageContext.request.contextPath}/admin/cars" class="btn-secondary" style="display:inline-block; margin-top:1rem; text-align:center; width:100%; box-sizing:border-box;">Cancel</a>
            </form>
        </div>
    </div>
</div>

<script>
    function previewImage(filename) {
        const container = document.getElementById('imagePreviewContainer');
        const img = document.getElementById('imagePreview');
        if (filename) {
            let src = filename;
            if (!filename.startsWith('/') && !filename.startsWith('http')) {
                src = '${pageContext.request.contextPath}/images/' + filename;
            } else if (filename.startsWith('/')) {
                src = '${pageContext.request.contextPath}' + filename;
            }
            img.src = src;
            container.style.display = 'block';
        } else {
            img.src = '';
            container.style.display = 'none';
        }
    }

    document.addEventListener('DOMContentLoaded', () => {
        const input = document.getElementById('imageUrlInput');
        if (input && input.value) {
            previewImage(input.value);
        }
    });
</script>
</body>
</html>
