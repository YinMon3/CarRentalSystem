package com.carrental.controller;

import com.carrental.entity.Car;
import com.carrental.entity.Customer;
import com.carrental.repository.CarRepository;
import com.carrental.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private CarRepository carRepository;

    @Autowired
    private CustomerRepository customerRepository;

    private List<String> getImageFiles() {
        List<String> images = new ArrayList<>();
        try {
            File dir = new File("src/main/resources/static/images");
            if (dir.exists() && dir.isDirectory()) {
                File[] files = dir.listFiles();
                if (files != null) {
                    for (File f : files) {
                        if (f.isFile() && (f.getName().toLowerCase().endsWith(".jpg") || f.getName().toLowerCase().endsWith(".png") || f.getName().toLowerCase().endsWith(".jpeg"))) {
                            images.add(f.getName());
                        }
                    }
                }
            }
        } catch (Exception e) {
            // Fallback
        }
        return images;
    }

    // --- Car CRUD ---

    @GetMapping("/cars/add")
    public String showAddCarForm(Model model) {
        model.addAttribute("car", new Car());
        model.addAttribute("imageFiles", getImageFiles());
        return "admin-car-form";
    }

    @PostMapping("/cars/save")
    public String saveCar(@ModelAttribute Car car) {
        carRepository.save(car);
        return "redirect:/admin/cars";
    }

    @GetMapping("/cars/edit/{id}")
    public String showEditCarForm(@PathVariable("id") Long id, Model model) {
        Car car = carRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid car Id:" + id));
        model.addAttribute("car", car);
        model.addAttribute("imageFiles", getImageFiles());
        return "admin-car-form";
    }

    @GetMapping("/cars/delete/{id}")
    public String deleteCar(@PathVariable("id") Long id, RedirectAttributes redirectAttributes) {
        Car car = carRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid car Id:" + id));
        if (car.getRentals() != null && !car.getRentals().isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "ဤကားအား ငှားရမ်းထားသောကြောင့် (သို့မဟုတ်) booking/rental records များ ရှိနေသောကြောင့် ဖျက်၍မရပါ!");
            return "redirect:/admin/cars";
        }
        carRepository.delete(car);
        redirectAttributes.addFlashAttribute("message", "ကားအား စာရင်းထဲမှ အောင်မြင်စွာ ဖျက်သိမ်းပြီးပါပြီ။");
        return "redirect:/admin/cars";
    }

    // --- User (Customer) CRUD ---

    @GetMapping("/users")
    public String listUsers(Model model) {
        model.addAttribute("users", customerRepository.findAll());
        return "admin-users";
    }

    @GetMapping("/users/add")
    public String showAddUserForm(Model model) {
        model.addAttribute("user", new Customer());
        return "admin-user-form";
    }

    @PostMapping("/users/save")
    public String saveUser(@ModelAttribute Customer customer) {
        // In a real app, we should use UserService to encode password if it's new
        // For simplicity in this dummy form, we'll just save it.
        customerRepository.save(customer);
        return "redirect:/admin/users";
    }

    @GetMapping("/users/edit/{id}")
    public String showEditUserForm(@PathVariable("id") Long id, Model model) {
        Customer customer = customerRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid user Id:" + id));
        model.addAttribute("user", customer);
        return "admin-user-form";
    }

    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable("id") Long id) {
        Customer customer = customerRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid user Id:" + id));
        customerRepository.delete(customer);
        return "redirect:/admin/users";
    }
}
