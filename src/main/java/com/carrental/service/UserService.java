package com.carrental.service;

import com.carrental.entity.Customer;
import com.carrental.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.regex.Pattern;

@Service
public class UserService {

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    // Minimum 8 characters, at least 1 special character
    private static final String PASSWORD_PATTERN = "^(?=.*[!@#$%^&*()-+=]).{8,}$";

    public Customer registerNewCustomer(Customer customer) throws Exception {
        // 1. Validate Email Domain
        if (!customer.getEmail().endsWith("@gmail.com")) {
            throw new Exception("Only @gmail.com emails are allowed.");
        }

        // 2. Validate Password Rules
        if (!Pattern.matches(PASSWORD_PATTERN, customer.getPassword())) {
            throw new Exception("Password must be at least 8 characters long and contain at least 1 special character.");
        }

        // 3. Encrypt Password
        customer.setPassword(passwordEncoder.encode(customer.getPassword()));

        // 4. Save Customer
        return customerRepository.save(customer);
    }
}
