cat << 'EOF' > README.md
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

## Setup & Run

1. **Clone the repository**

       git clone https://github.com/YinMon3/CarRentalSystem.git
       cd CarRentalSystem

2. **Configure the database**
   - Create a MySQL database (e.g., `CarRentalDB`).
   - Update your database URL, username, and password in `src/main/resources/application.properties`.

3. **Run the application**

   - **macOS / Linux:**

         ./mvnw spring-boot:run

   - **Windows:**

         mvnw.cmd spring-boot:run

4. **Access the app**
   Open your browser and go to `http://localhost:8080` (or the port configured in `application.properties`).

## License

This project is intended for educational and portfolio purposes.
EOF
