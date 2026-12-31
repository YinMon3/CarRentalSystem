package com.carrental.controller;

import com.carrental.entity.Customer;
import com.carrental.repository.CarRepository;
import com.carrental.service.UserService;
import com.carrental.entity.Rental;
import com.carrental.repository.CustomerRepository;
import com.carrental.repository.RentalRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.carrental.service.RentalService;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PathVariable;
import java.time.LocalDate;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Controller
public class WebController {

    @Autowired
    private CarRepository carRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private RentalRepository rentalRepository;

    @Autowired
    private RentalService rentalService;

    @Autowired
    private UserService userService;

    @GetMapping("/")
    public String index(@RequestParam(value = "brand", required = false) String brand, Model model) {
        if (brand != null && !brand.trim().isEmpty() && !"All".equalsIgnoreCase(brand)) {
            model.addAttribute("cars", carRepository.findByBrand(brand));
            model.addAttribute("selectedBrand", brand);
        } else {
            model.addAttribute("cars", carRepository.findAll());
            model.addAttribute("selectedBrand", "All");
        }
        model.addAttribute("brands", carRepository.findDistinctBrands());
        return "index";
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/register")
    public String register(Model model) {
        model.addAttribute("customer", new Customer());
        return "register";
    }

    @PostMapping("/register")
    public String processRegistration(@ModelAttribute Customer customer, Model model, jakarta.servlet.http.HttpServletRequest request) {
        try {
            // Store raw password before encryption
            String rawPassword = customer.getPassword();
            
            userService.registerNewCustomer(customer);
            
            // Auto-login
            UsernamePasswordAuthenticationToken authReq = 
                new UsernamePasswordAuthenticationToken(customer.getUsername(), null, Collections.singletonList(new SimpleGrantedAuthority("ROLE_USER")));
            org.springframework.security.core.context.SecurityContext sc = SecurityContextHolder.getContext();
            sc.setAuthentication(authReq);
            jakarta.servlet.http.HttpSession session = request.getSession(true);
            session.setAttribute("SPRING_SECURITY_CONTEXT", sc);
            
            return "redirect:/dashboard";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "register";
        }
    }

    @GetMapping("/dashboard")
    public String dashboard(Authentication authentication, Model model) {
        if (authentication != null) {
            String username = authentication.getName();
            Optional<Customer> customerOpt = customerRepository.findByUsername(username);
            if (customerOpt.isPresent()) {
                Customer customer = customerOpt.get();
                model.addAttribute("customer", customer);
                List<Rental> rentals = rentalRepository.findByCustomer_CustomerID(customer.getCustomerID());
                model.addAttribute("rentals", rentals);
                model.addAttribute("totalRentals", rentals.size());
            }
        }
        return "dashboard"; 
    }

    @GetMapping("/loginSuccess")
    public String loginSuccess(Authentication authentication) {
        if (authentication.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"))) {
            return "redirect:/admin/dashboard";
        }
        return "redirect:/dashboard";
    }

    // --- Admin Routes ---
    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        long totalVehicles = carRepository.count();
        List<Rental> allRentals = rentalRepository.findAll();
        long activeRentals = allRentals.stream().filter(r -> "APPROVED".equals(r.getStatus())).count();
        long pendingReturns = activeRentals;
        
        java.math.BigDecimal totalRevenue = allRentals.stream()
                .filter(r -> "APPROVED".equals(r.getStatus()) || "COMPLETED".equals(r.getStatus()))
                .map(Rental::getTotalCost)
                .reduce(java.math.BigDecimal.ZERO, java.math.BigDecimal::add);
                
        model.addAttribute("totalVehicles", totalVehicles);
        model.addAttribute("activeRentals", activeRentals);
        model.addAttribute("pendingReturns", pendingReturns);
        model.addAttribute("totalRevenue", totalRevenue);
        
        return "admin-dashboard";
    }

    @GetMapping("/admin/cars")
    public String adminCars(Model model) {
        model.addAttribute("cars", carRepository.findAll());
        return "admin-cars";
    }

    @GetMapping("/admin/rentals")
    public String adminRentals(Model model) {
        model.addAttribute("rentals", rentalRepository.findAll());
        return "admin-rentals";
    }

    @PostMapping("/admin/rentals/return/{id}")
    public String processReturn(@PathVariable("id") Long id) {
        try {
            rentalService.processCarReturn(id, LocalDate.now());
        } catch (Exception e) {
            // Ignore or log error
        }
        return "redirect:/admin/rentals";
    }

    @PostMapping("/admin/rentals/approve/{id}")
    public String approveRental(@PathVariable("id") Long id) {
        try {
            rentalService.approveRental(id);
        } catch (Exception e) {
            // Ignore or log error
        }
        return "redirect:/admin/rentals";
    }

    @PostMapping("/admin/rentals/reject/{id}")
    public String rejectRental(@PathVariable("id") Long id) {
        try {
            rentalService.rejectRental(id);
        } catch (Exception e) {
            // Ignore or log error
        }
        return "redirect:/admin/rentals";
    }

    @GetMapping("/book-car")
    public String bookCar(@RequestParam("carId") Long carId, Authentication authentication, Model model) {
        if (authentication != null) {
            String username = authentication.getName();
            Optional<Customer> customerOpt = customerRepository.findByUsername(username);
            if (customerOpt.isPresent()) {
                model.addAttribute("customer", customerOpt.get());
            }
        }
        carRepository.findById(carId).ifPresent(car -> model.addAttribute("car", car));
        return "book-car";
    }

    @PostMapping("/book")
    public String processBooking(
            @RequestParam("carId") Long carId,
            @RequestParam("startDate") String startDateStr,
            @RequestParam("endDate") String endDateStr,
            @RequestParam(value = "name", required = false) String name,
            @RequestParam(value = "phone", required = false) String phone,
            @RequestParam(value = "licenseNo", required = false) String licenseNo,
            @RequestParam(value = "nrc", required = false) String nrc,
            @RequestParam(value = "address", required = false) String address,
            Authentication authentication) {
        
        if (authentication == null) {
            return "redirect:/login";
        }
        
        String username = authentication.getName();
        Customer customer = customerRepository.findByUsername(username)
                .orElseThrow(() -> new IllegalArgumentException("Customer not found"));
        
        // Update profile if values are filled
        boolean profileUpdated = false;
        if (name != null && !name.trim().isEmpty()) { customer.setName(name); profileUpdated = true; }
        if (phone != null && !phone.trim().isEmpty()) { customer.setPhone(phone); profileUpdated = true; }
        if (licenseNo != null && !licenseNo.trim().isEmpty()) { customer.setLicenseNo(licenseNo); profileUpdated = true; }
        if (nrc != null && !nrc.trim().isEmpty()) { customer.setNrc(nrc); profileUpdated = true; }
        if (address != null && !address.trim().isEmpty()) { customer.setAddress(address); profileUpdated = true; }
        
        if (profileUpdated) {
            customerRepository.save(customer);
        }
        
        try {
            LocalDate startDate = LocalDate.parse(startDateStr);
            LocalDate endDate = LocalDate.parse(endDateStr);
            rentalService.createReservation(customer, carId, startDate, endDate, "Credit Card");
        } catch (Exception e) {
            return "redirect:/book-car?carId=" + carId + "&error=" + e.getMessage();
        }
        
        return "redirect:/my-rentals";
    }

    @GetMapping("/my-rentals")
    public String myRentals(Authentication authentication, Model model) {
        if (authentication != null) {
            String username = authentication.getName();
            Optional<Customer> customerOpt = customerRepository.findByUsername(username);
            if (customerOpt.isPresent()) {
                List<Rental> rentals = rentalRepository.findByCustomer_CustomerID(customerOpt.get().getCustomerID());
                model.addAttribute("rentals", rentals);
            }
        }
        return "my-rentals";
    }
}
