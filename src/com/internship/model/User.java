package com.internship.model;

// Phase 1: User entity with attributes, constructors, methods, basic validation
public class User {
    private String username;
    private String password;
    private String email;

    public User() {}

    public User(String username, String password, String email) {
        this.username = username;
        this.password = password;
        this.email = email;
    }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    // Basic validation logic (string handling)
    public boolean isValid() {
        return username != null && !username.trim().isEmpty()
            && password != null && password.length() >= 6
            && email != null && email.contains("@");
    }

    // Simple JSON representation (Phase 3 requirement)
    public String toJson() {
        return String.format("{\"username\":\"%s\",\"email\":\"%s\"}", username, email);
    }
}
