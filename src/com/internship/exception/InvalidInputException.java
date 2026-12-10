package com.internship.exception;

// Phase 2: Custom checked exception for invalid registration/login input
public class InvalidInputException extends Exception {
    public InvalidInputException(String message) {
        super(message);
    }
}
