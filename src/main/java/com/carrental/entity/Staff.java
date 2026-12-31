package com.carrental.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "Staff")
public class Staff {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long staffID;

    @Column(nullable = false, length = 100)
    private String staffName;

    @Column(length = 20)
    private String staffPhone;

    @Column(length = 50)
    private String staffNrc;

    @Column(length = 100)
    private String staffEmail;

    @Column(columnDefinition = "TEXT")
    private String staffAddress;

    // Getters and Setters
    public Long getStaffID() { return staffID; }
    public void setStaffID(Long staffID) { this.staffID = staffID; }

    public String getStaffName() { return staffName; }
    public void setStaffName(String staffName) { this.staffName = staffName; }

    public String getStaffPhone() { return staffPhone; }
    public void setStaffPhone(String staffPhone) { this.staffPhone = staffPhone; }

    public String getStaffNrc() { return staffNrc; }
    public void setStaffNrc(String staffNrc) { this.staffNrc = staffNrc; }

    public String getStaffEmail() { return staffEmail; }
    public void setStaffEmail(String staffEmail) { this.staffEmail = staffEmail; }

    public String getStaffAddress() { return staffAddress; }
    public void setStaffAddress(String staffAddress) { this.staffAddress = staffAddress; }
}
