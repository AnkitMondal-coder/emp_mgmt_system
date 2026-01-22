package controller;

import java.io.IOException;
import java.util.List;

import dao.EmployeeDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Employee;

@WebServlet("/employee")
public class EmployeeServlet extends HttpServlet {

    private EmployeeDAO employeeDAO;

    @Override
    public void init() {
        employeeDAO = new EmployeeDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {

            case "edit":
                showEditForm(request, response);
                break;

            case "delete":
                deleteEmployee(request, response);
                break;

            default:
                listEmployees(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {

            case "add":
                addEmployee(request, response);
                break;

            case "update":
                updateEmployee(request, response);
                break;

            default:
                response.sendRedirect("dashboard.jsp");
                break;
        }
    }

    // ================= METHODS =================

    private void listEmployees(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Employee> list = employeeDAO.getAllEmployees();
        request.setAttribute("empList", list);
        request.getRequestDispatcher("viewEmployees.jsp").forward(request, response);
    }

    private void addEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Employee emp = new Employee();
        emp.setEmpId(Integer.parseInt(request.getParameter("empId")));
        emp.setName(request.getParameter("name"));
        emp.setEmail(request.getParameter("email"));
        emp.setDepartment(request.getParameter("department"));
        emp.setDesignation(request.getParameter("designation"));
        emp.setSalary(Double.parseDouble(request.getParameter("salary")));

        employeeDAO.addEmployee(emp);
        response.sendRedirect("employee?action=list");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int empId = Integer.parseInt(request.getParameter("empId"));
        Employee emp = employeeDAO.getEmployeeById(empId);

        request.setAttribute("employee", emp);
        request.getRequestDispatcher("updateEmployee.jsp").forward(request, response);
    }

    private void updateEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Employee emp = new Employee();
        emp.setEmpId(Integer.parseInt(request.getParameter("empId")));
        emp.setName(request.getParameter("name"));
        emp.setEmail(request.getParameter("email"));
        emp.setDepartment(request.getParameter("department"));
        emp.setDesignation(request.getParameter("designation"));
        emp.setSalary(Double.parseDouble(request.getParameter("salary")));

        employeeDAO.updateEmployee(emp);
        response.sendRedirect("employee?action=list");
    }

    private void deleteEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int empId = Integer.parseInt(request.getParameter("empId"));
        employeeDAO.deleteEmployee(empId);

        response.sendRedirect("employee?action=list");
    }
}
