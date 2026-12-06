
package com.college.model;

public class Student {

    private int id;
    private String name;
    private String email;
    private String password;
    private String mobile;
    private String role;

    public Student(int id, String name, String email,
                   String password, String mobile, String role) {

        this.id = id;
        this.name = name;
        this.email = email;
        this.password = password;
        this.mobile = mobile;
        this.role = role;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getPassword() { return password; }
    public String getMobile() { return mobile; }
    public String getRole() { return role; }
}
