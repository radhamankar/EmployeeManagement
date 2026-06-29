package com.employee.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.employee.dao.EmployeeDao;
import com.employee.model.Employee;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    @Autowired
    private EmployeeDao employeeDao;

    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    @Override
    public void registerEmployee(Employee employee) {

        // Encrypt Password
        employee.setPassword(passwordEncoder.encode(employee.getPassword()));

        employeeDao.saveEmployee(employee);
    }

    @Override
    public Employee loginEmployee(String loginId, String password) {

        Employee employee = employeeDao.findByLoginId(loginId);

        if (employee != null &&
                passwordEncoder.matches(password, employee.getPassword())) {

            return employee;
        }

        return null;
    }

    @Override
    public Employee getEmployeeByLoginId(String loginId) {
        return employeeDao.findByLoginId(loginId);
    }

    @Override
    public List<Employee> getAllEmployees() {
        return employeeDao.getAllEmployees();
    }

}