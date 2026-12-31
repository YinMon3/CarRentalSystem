package com.carrental.service;

import com.carrental.entity.Admin;
import com.carrental.entity.Customer;
import com.carrental.repository.AdminRepository;
import com.carrental.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.Optional;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    @Autowired
    private AdminRepository adminRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Override
    public UserDetails loadUserByUsername(String identifier) throws UsernameNotFoundException {
        // Try finding as Admin by Email or Username
        Optional<Admin> adminOpt = adminRepository.findByEmail(identifier);
        if (adminOpt.isEmpty()) {
            adminOpt = adminRepository.findByUsername(identifier);
        }
        if (adminOpt.isPresent()) {
            Admin admin = adminOpt.get();
            return new org.springframework.security.core.userdetails.User(
                    admin.getUsername(),
                    admin.getPassword(),
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_ADMIN"))
            );
        }

        // Try finding as Customer by Email or Username
        Optional<Customer> customerOpt = customerRepository.findByEmail(identifier);
        if (customerOpt.isEmpty()) {
            customerOpt = customerRepository.findByUsername(identifier);
        }

        if (customerOpt.isPresent()) {
            Customer customer = customerOpt.get();
            return new org.springframework.security.core.userdetails.User(
                    customer.getUsername(), // or getEmail() depending on preference
                    customer.getPassword(),
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_USER"))
            );
        }

        throw new UsernameNotFoundException("User not found with identifier: " + identifier);
    }
}
