package com.employee.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Repository;

import com.employee.model.Employee;
import com.employee.util.HibernateUtil;

@Repository
public class EmployeeDaoImpl implements EmployeeDao {

    @Override
    public void saveEmployee(Employee employee) {

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction transaction = session.beginTransaction();

        session.save(employee);

        transaction.commit();
        session.close();
    }

    @Override
    public Employee findByLoginId(String loginId) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Employee employee = session.createQuery(
                "from Employee where loginId = :loginId", Employee.class)
                .setParameter("loginId", loginId)
                .uniqueResult();

        session.close();

        return employee;
    }

    @Override
    public List<Employee> getAllEmployees() {

        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Employee> list = session.createQuery("from Employee", Employee.class)
                .list();

        session.close();

        return list;
    }

}