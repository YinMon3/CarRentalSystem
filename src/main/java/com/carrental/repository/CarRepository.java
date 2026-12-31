package com.carrental.repository;

import com.carrental.entity.Car;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CarRepository extends JpaRepository<Car, Long> {
    List<Car> findByStatus(String status);
    List<Car> findByBrand(String brand);

    @org.springframework.data.jpa.repository.Query("SELECT DISTINCT c.brand FROM Car c")
    List<String> findDistinctBrands();
}
