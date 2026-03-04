package model;

public class Employee {
    protected int id;
    protected String name;
    protected String email;
    protected String role;

    public Employee(int id, String name, String email, String role) {
        this.id = id; this.name = name; this.email = email; this.role = role;
    }

    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getRole() { return role; }
}
