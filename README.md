# Car Rental System

A full-stack **Java Spring Boot** and **Maven** web application for managing car rentals, customer bookings, and fleet administration.

## Features

### User Portal
- **Browse & Search Fleet:** View available vehicles with images and details.
- **Account Management:** User registration and login with validation support (`nrc.json` and `license.json`).
- **Book a Car:** Reserve vehicles directly through the booking interface (`book-car.jsp`).
- **My Rentals:** Track current and past rental history (`my-rentals.jsp`).

### Admin Dashboard
- **Dashboard Overview:** Centralized management panel for rental operations (`admin-dashboard.jsp`).
- **Car Management:** Add, update, and manage rental vehicles (`admin-cars.jsp`, `admin-car-form.jsp`).
- **Rental Management:** Monitor and process customer rentals (`admin-rentals.jsp`).
- **User Management:** View and edit registered users (`admin-users.jsp`, `admin-user-form.jsp`).

## Tech Stack

- **Backend:** Java, Spring Boot, Maven (`mvnw`)
- **Frontend:** JSP, HTML, CSS (`style.css`), JavaScript (`main.js`)
- **Database:** MySQL (configure connection details in `src/main/resources/application.properties`)

## Project Structure

```text
CarRentalSystem/
├── src/
│   ├── main/
│   │   ├── java/com/carrental/        # Controllers, models, services, repositories
│   │   ├── resources/static/          # Images and validation JSON files (nrc.json, license.json)
│   │   └── webapp/
│   │       ├── WEB-INF/views/         # JSP views (user & admin pages)
│   │       ├── css/style.css          # Stylesheet
│   │       └── js/main.js             # Client-side scripts
│   └── test/java/com/carrental/       # Application tests
├── pom.xml                            # Maven configuration
└── mvnw / mvnw.cmd                    # Maven wrapper scripts
