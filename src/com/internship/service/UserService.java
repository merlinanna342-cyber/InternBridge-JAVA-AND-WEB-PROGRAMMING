package com.internship.service;

import com.internship.model.User;
import com.internship.exception.InvalidInputException;
import java.util.HashMap;
import java.util.Map;

// Phase 2: implements UserValidator, handles exceptions for invalid inputs
// Users stored in-memory (static map) - no external database required
public class UserService implements UserValidator {
    private static final Map<String, User> users = new HashMap<>();

    @Override
    public void registerUser(User user) throws InvalidInputException {
        if (!user.isValid()) {
            throw new InvalidInputException("Please enter a valid username, email and a password of at least 6 characters.");
        }
        if (users.containsKey(user.getUsername())) {
            throw new InvalidInputException("Username already exists. Please choose another username.");
        }
        users.put(user.getUsername(), user);
    }

    @Override
    public User authenticate(String username, String password) throws InvalidInputException {
        User user = users.get(username);
        if (user == null || !user.getPassword().equals(password)) {
            throw new InvalidInputException("Invalid username or password.");
        }
        return user;
    }
}
