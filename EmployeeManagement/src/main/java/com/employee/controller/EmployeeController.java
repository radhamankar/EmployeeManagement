package com.employee.controller;
import javax.servlet.http.HttpServletResponse;

import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.employee.model.Employee;
import com.employee.service.EmployeeService;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    // Home Page
    @GetMapping("/")
    public String index() {
        return "redirect:/home";
    }

    @GetMapping("/home")
    public String home() {
        return "home";
    }

    // Registration Page
    @GetMapping("/register")
    public String register(Model model) {

        model.addAttribute("employee", new Employee());

        return "register";
    }

    // Registration Form
    @PostMapping("/registerForm")
    public String registerForm(
            @Valid @ModelAttribute("employee") Employee employee,
            BindingResult result,
            Model model) {

        try {

        	if (result.hasErrors()) {

        	    System.out.println("Validation Errors = " + result.getFieldErrors());

        	    model.addAttribute("employee", employee);

        	    return "register";
        	}

            Employee checkEmployee =
                    employeeService.getEmployeeByLoginId(employee.getLoginId());

            if (checkEmployee != null) {

                model.addAttribute("errorMsg",
                        "Login ID already exists.");

                model.addAttribute("employee", employee);

                return "register";
            }

            // Save Employee
            employeeService.registerEmployee(employee);

            model.addAttribute("successMsg",
                    "Registration Successful. Please Login.");

            return "login";

        } catch (Exception e) {

            System.out.println("Registration Error : "
                    + e.getMessage());

            model.addAttribute("errorMsg",
                    "Something went wrong while registering. Please try again.");

            model.addAttribute("employee", employee);

            return "register";
        }
    }

 // Login Page
    @GetMapping("/login")
    public String login() {

        return "login";
    }

    // Login Form
    @PostMapping("/loginForm")
    public String loginForm(@RequestParam("loginId") String loginId,
                            @RequestParam("password") String password,
                            HttpSession session,
                            Model model) {

        try {

            Employee employee =
                    employeeService.loginEmployee(loginId, password);

            if (employee != null) {

                session.setAttribute("loggedInEmp", employee);

                return "redirect:/welcome";
            }

            model.addAttribute("errorMsg",
                    "Invalid Login ID or Password.");

            return "login";

        } catch (Exception e) {

            System.out.println("Login Error : " + e.getMessage());

            model.addAttribute("errorMsg",
                    "Unable to login. Please try again.");

            return "login";
        }
    }
    
    // Welcome Page
    @GetMapping("/welcome")
    public String welcome(HttpSession session,
                          Model model,
                          HttpServletResponse response) {

        // Prevent browser caching
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        Employee employee =
                (Employee) session.getAttribute("loggedInEmp");

        if (employee == null) {
            return "redirect:/login";
        }

        model.addAttribute("employeeList",
                employeeService.getAllEmployees());

        return "welcome";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session, Model model) {

        try {

            session.invalidate();

            model.addAttribute("logoutMsg",
                    "Logout Successfully.");

            return "login";

        } catch (Exception e) {

            System.out.println("Logout Error : " + e.getMessage());

            model.addAttribute("errorMsg",
                    "Unable to logout.");

            return "welcome";
        }
    }
    

}