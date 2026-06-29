package com.employee.model;
import javax.persistence.*;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

@Entity
@Table(name = "employee")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @NotBlank(message = "Please enter your full name.")
    @Size(min = 3, max = 50, message = "Name must be between 3 and 50 characters.")
    private String name;

    @NotBlank(message = "Please select your date of birth.")
    private String dob;

    @NotBlank(message = "Please select your gender.")
    private String gender;

    @NotBlank(message = "Please enter your address.")
    private String address;

    @NotBlank(message = "Please enter your city.")
    private String city;

    @NotBlank(message = "Please enter your state.")
    private String state;

    @NotBlank(message = "Please enter a Login ID.")
    @Size(min = 4, max = 20, message = "Login ID must be between 4 and 20 characters.")
    @Column(name = "login_id")
    private String loginId;

    @NotBlank(message = "Please enter a password.")
    @Size(min = 6, message = "Password must be at least 6 characters long.")
    private String password;

   

    public Employee() {
    }

    
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDob() {
        return dob;
    }

    public void setDob(String dob) {
        this.dob = dob;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getLoginId() {
        return loginId;
    }

    public void setLoginId(String loginId) {
        this.loginId = loginId;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
    
}