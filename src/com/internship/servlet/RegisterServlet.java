package com.internship.servlet;

import com.internship.model.User;
import com.internship.service.UserService;
import com.internship.exception.InvalidInputException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

// Phase 4: process registration using Servlet (GET/POST)
public class RegisterServlet extends HttpServlet {
    private final UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.html").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");

        resp.setContentType("text/html;charset=UTF-8");
        try {
            userService.registerUser(new User(username, password, email));
            resp.sendRedirect("login.html?registered=true");
        } catch (InvalidInputException e) {
            String safeMessage = e.getMessage().replace("&","&amp;").replace("<","&lt;").replace(">","&gt;");
            resp.getWriter().println("<!DOCTYPE html><html><head><title>Registration Error</title><link rel='stylesheet' href='css/style.css'></head>"
                + "<body><main class='center-page'><section class='status-card error-card'><div class='status-icon'>!</div>"
                + "<h1>Registration could not be completed</h1><p>"+safeMessage+"</p><a class='btn primary' href='register.html'>Back to registration</a></section></main></body></html>");
        }
    }
}
