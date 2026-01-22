package model;

public class Employee {

    private int empId;
    private String name;
    private String email;
    private String phone;
    private String department;
    private String designation;
    private double salary;

    // No-argument constructor (required for JSP/Servlets)
    public Employee() {
    }

    // Constructor without empId (used while inserting)
    public Employee(String name, String email, String phone,
                    String department, String designation, double salary) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.department = department;
        this.designation = designation;
        this.salary = salary;
    }

    // Constructor with empId (used while updating / fetching)
    public Employee(int empId, String name, String email, String phone,
                    String department, String designation, double salary) {
        this.empId = empId;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.department = department;
        this.designation = designation;
        this.salary = salary;
    }

    // Getters and Setters
    public int getEmpId() {
        return empId;
    }

    public void setEmpId(int empId) {
        this.empId = empId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getDesignation() {
        return designation;
    }

    public void setDesignation(String designation) {
        this.designation = designation;
    }

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }
}