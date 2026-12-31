package com.carrental.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.util.List;

@Entity
@Table(name = "Car")
public class Car {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long carID;

    @Column(nullable = false, unique = true, length = 20)
    private String plateNo;

    @Column(nullable = false, length = 50)
    private String brand;

    @Column(nullable = false, length = 50)
    private String model;

    @Column(nullable = false)
    private Integer year;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal rentalRate;

    @Column(columnDefinition = "ENUM('Available', 'Rented', 'Maintenance') DEFAULT 'Available'")
    private String status = "Available";

    // Extra fields to match UI design 
    private Integer seats;

    @Column(name = "image_url")
    private String imageUrl;

    @OneToMany(mappedBy = "car")
    private List<Rental> rentals;

    // Getters and Setters
    public List<Rental> getRentals() { return rentals; }
    public void setRentals(List<Rental> rentals) { this.rentals = rentals; }

    public Long getCarID() { return carID; }
    public void setCarID(Long carID) { this.carID = carID; }

    public String getPlateNo() { return plateNo; }
    public void setPlateNo(String plateNo) { this.plateNo = plateNo; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }

    public Integer getYear() { return year; }
    public void setYear(Integer year) { this.year = year; }

    public BigDecimal getRentalRate() { return rentalRate; }
    public void setRentalRate(BigDecimal rentalRate) { this.rentalRate = rentalRate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Integer getSeats() { return seats; }
    public void setSeats(Integer seats) { this.seats = seats; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    @Transient
    public String getResolvedImageUrl() {
        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            return null;
        }
        String path = imageUrl;
        if (!path.startsWith("/")) {
            path = "/images/" + brand + "/" + path;
        } else if (path.startsWith("/images/") && 
                   !path.contains("/images/Suzuki/") && 
                   !path.contains("/images/Toyota/") && 
                   !path.contains("/images/Honda/") && 
                   !path.contains("/images/Mitsubishi/")) {
            path = "/images/" + brand + "/" + path.substring(8);
        }
        return path;
    }

    @Transient
    public boolean isImageValid() {
        String path = getResolvedImageUrl();
        if (path == null) return false;
        
        java.io.File file = new java.io.File("src/main/resources/static" + path);
        if (file.exists() && file.isFile()) {
            return true;
        }
        
        try {
            return new org.springframework.core.io.ClassPathResource("static" + path).exists();
        } catch (Exception e) {
            return false;
        }
    }
}
