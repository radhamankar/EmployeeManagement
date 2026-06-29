package com.employee.dao;

import java.util.List;

import com.employee.model.Employee;

public interface EmployeeDao {

    void saveEmployee(Employee employee);

    Employee findByLoginId(String loginId);

    List<Employee> getAllEmployees();

}