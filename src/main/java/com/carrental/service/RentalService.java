package com.carrental.service;

import com.carrental.entity.Car;
import com.carrental.entity.Customer;
import com.carrental.entity.Payment;
import com.carrental.entity.Rental;
import com.carrental.repository.CarRepository;
import com.carrental.repository.RentalRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.ParameterMode;
import jakarta.persistence.StoredProcedureQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@Service
public class RentalService {

    @Autowired
    private RentalRepository rentalRepository;

    @Autowired
    private CarRepository carRepository;

    @Autowired
    private EntityManager entityManager;

    @Transactional
    public Rental createReservation(Customer customer, Long carId, LocalDate startDate, LocalDate endDate, String paymentMethod) throws Exception {
        Car car = carRepository.findById(carId).orElseThrow(() -> new Exception("Car not found"));

        if (!"Available".equals(car.getStatus())) {
            throw new Exception("Car is not available for the selected dates");
        }

        long days = ChronoUnit.DAYS.between(startDate, endDate);
        if (days <= 0) days = 1; // Minimum 1 day rental

        BigDecimal totalCost = car.getRentalRate().multiply(BigDecimal.valueOf(days));

        Payment payment = new Payment();
        payment.setPaymentDate(LocalDate.now());
        payment.setPaymentMethod(paymentMethod);
        payment.setAmount(totalCost);

        Rental rental = new Rental();
        rental.setCustomer(customer);
        rental.setCar(car);
        rental.setStartDate(startDate);
        rental.setEndDate(endDate);
        rental.setTotalCost(totalCost);
        rental.setPayment(payment);
        rental.setStatus("PENDING");

        return rentalRepository.save(rental);
    }

    @Transactional
    public void approveRental(Long rentalId) throws Exception {
        try {
            StoredProcedureQuery query = entityManager.createStoredProcedureQuery("ApproveRental");
            query.registerStoredProcedureParameter("p_rentalID", Long.class, ParameterMode.IN);
            query.setParameter("p_rentalID", rentalId);
            query.execute();
        } catch (Exception e) {
            throw new Exception("Failed to approve rental: " + e.getMessage(), e);
        }
    }

    @Transactional
    public void rejectRental(Long rentalId) throws Exception {
        Rental rental = rentalRepository.findById(rentalId)
                .orElseThrow(() -> new Exception("Rental not found"));
        rental.setStatus("REJECTED");
        
        Car car = rental.getCar();
        car.setStatus("Available");
        carRepository.save(car);
        
        rentalRepository.save(rental);
    }

    @Transactional
    public BigDecimal processCarReturn(Long rentalId, LocalDate returnDate) {
        // Calling the stored procedure "ProcessCarReturn" created in Phase 1
        StoredProcedureQuery query = entityManager.createStoredProcedureQuery("ProcessCarReturn");
        
        query.registerStoredProcedureParameter("p_rentalID", Long.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("p_returnDate", LocalDate.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("p_lateFee", BigDecimal.class, ParameterMode.OUT);

        query.setParameter("p_rentalID", rentalId);
        query.setParameter("p_returnDate", returnDate);

        query.execute();

        Rental rental = rentalRepository.findById(rentalId).orElse(null);
        if (rental != null) {
            rental.setStatus("COMPLETED");
            rentalRepository.save(rental);
        }

        return (BigDecimal) query.getOutputParameterValue("p_lateFee");
    }
}
