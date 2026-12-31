package com.carrental;

import com.carrental.entity.Admin;
import com.carrental.repository.AdminRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.password.PasswordEncoder;

@SpringBootApplication
public class CarRentalSystemApplication {

	public static void main(String[] args) {
		SpringApplication.run(CarRentalSystemApplication.class, args);
	}

	@Bean
	public CommandLineRunner initAdminPassword(AdminRepository adminRepository, PasswordEncoder passwordEncoder, org.springframework.jdbc.core.JdbcTemplate jdbcTemplate) {
		return args -> {
			// Clean up Hibernate's automatically generated snake_case columns if they exist
			try {
				jdbcTemplate.execute("ALTER TABLE Rental DROP COLUMN start_date");
			} catch (Exception e) {}
			try {
				jdbcTemplate.execute("ALTER TABLE Rental DROP COLUMN end_date");
			} catch (Exception e) {}
			try {
				jdbcTemplate.execute("ALTER TABLE Rental DROP COLUMN total_cost");
			} catch (Exception e) {}
			try {
				jdbcTemplate.execute("ALTER TABLE Car ADD COLUMN image_url VARCHAR(255)");
			} catch (Exception e) {}
			try {
				jdbcTemplate.execute("ALTER TABLE Car DROP COLUMN rental_rate");
			} catch (Exception e) {}
			try {
				jdbcTemplate.execute("ALTER TABLE Car DROP COLUMN plate_no");
			} catch (Exception e) {}

			// Update car image URLs to match copied images
			try {
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/suzuki-ertiga.jpg' WHERE brand = 'Suzuki' AND model = 'Ertiga'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/Suzuki-swift2020.jpg' WHERE brand = 'Suzuki' AND model = 'Swift'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/suzuki-ciaz.jpg' WHERE brand = 'Suzuki' AND model = 'Ciaz'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/toyota-crown2008.jpg' WHERE brand = 'Toyota' AND model = 'Crown'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/alphard2008.jpg' WHERE brand = 'Toyota' AND model = 'Alphard'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/honda-insight2010.jpg' WHERE brand = 'Honda' AND model = 'Insight'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/honda-fit2013.jpg' WHERE brand = 'Honda' AND model = 'Fit'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/toyota-corolla2015.jpg' WHERE brand = 'Toyota' AND model = 'Corolla'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/honda-civic2010.jpg' WHERE brand = 'Honda' AND model = 'Civic'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/Toyota-Belta.jpg' WHERE brand = 'Toyota' AND model = 'Belta'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/Toyota-Wish.jpg' WHERE brand = 'Toyota' AND model = 'Wish'");
				jdbcTemplate.execute("UPDATE Car SET image_url = '/images/Mitsubishi-Triton.jpg' WHERE brand = 'Mitsubishi' AND model = 'Triton'");
				System.out.println("Car image URLs updated in database successfully.");
			} catch (Exception e) {
				System.out.println("Failed to update car image URLs: " + e.getMessage());
			}

			adminRepository.findByUsername("admin").ifPresent(admin -> {
				if (!admin.getPassword().startsWith("$2a$")) {
					admin.setPassword(passwordEncoder.encode("admin123"));
					adminRepository.save(admin);
					System.out.println("Default Admin password updated to BCrypt format successfully.");
				}
			});
		};
	}
}
