package com.example.b5.service;

import com.example.b5.model.Employee;
import org.springframework.stereotype.Service;
import java.util.*;

@Service
public class EmployeeService {
    private List<Employee> employees = new ArrayList<>(Arrays.asList(
            new Employee("NV001", "Nguyễn Thị Lan", "Kế toán", 15000000, new Date(120, 2, 1), "Đang làm"),
            new Employee("NV002", "Trần Văn Hùng", "Kỹ thuật", 25000000, new Date(119, 6, 15), "Đang làm"),
            new Employee("NV003", "Lê Minh Đức", "Kinh doanh", 18500000, new Date(121, 10, 20), "Nghỉ phép"),
            new Employee("NV004", "Phạm Thu Hương", "Kỹ thuật", 22000000, new Date(122, 0, 5), "Đang làm"),
            new Employee("NV005", "Hoàng Văn Nam", "Kế toán", 12000000, new Date(123, 5, 10), "Thử việc")
    ));

    public List<Employee> getAll() { return employees; }

    public Employee getByCode(String code) {
        return employees.stream().filter(e -> e.getCode().equalsIgnoreCase(code)).findFirst().orElse(null);
    }

    public double calculateTechTotalSalary() {
        return employees.stream()
                .filter(e -> "Kỹ thuật".equals(e.getDepartment()))
                .mapToDouble(Employee::getSalary).sum();
    }
}