package com.employee.service;

import java.util.List;

import com.employee.model.Employee;

public interface EmployeeService {

    void registerEmployee(Employee employee);

    Employee loginEmployee(String loginId, String password);

    List<Employee> getAllEmployees();

    Employee getEmployeeByLoginId(String loginId);

}