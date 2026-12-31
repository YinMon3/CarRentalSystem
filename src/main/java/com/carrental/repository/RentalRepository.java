package com.carrental.repository;

import com.carrental.entity.Rental;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface RentalRepository extends JpaRepository<Rental, Long> {
    List<Rental> findByCustomer_CustomerID(Long customerId);
    List<Rental> findByCar_CarIDAndStatus(Long carId, String status);
}
