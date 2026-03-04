package dao;
import java.sql.*;
import java.util.*;
import model.Employee;

public class EmployeeDAO {
    private String url = "jdbc:mysql://localhost:3306/employee_db";
    private String user = "root";
    private String pass = "password";

    protected Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, user, pass);
    }

    public List<Employee> selectAllEmployees() {
        List<Employee> employees = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM employees")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                employees.add(new Employee(rs.getInt("id"), rs.getString("name"), rs.getString("email"), rs.getString("role")));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return employees;
    }
}