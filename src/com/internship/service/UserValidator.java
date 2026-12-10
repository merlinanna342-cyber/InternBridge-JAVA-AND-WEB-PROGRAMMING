package com.internship.service;

import com.internship.model.User;
import com.internship.exception.InvalidInputException;

// Phase 2: interface for user operations (validation/authentication)
public interface UserValidator {
    void registerUser(User user) throws InvalidInputException;
    User authenticate(String username, String password) throws InvalidInputException;
}
