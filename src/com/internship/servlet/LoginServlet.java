package com.internship.servlet;

import com.internship.model.User;
import com.internship.service.UserService;
import com.internship.exception.InvalidInputException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// Phase 4: validate credentials server-side, track session using HttpSession
public class LoginServlet extends HttpServlet {
    private final UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.html").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            User user = userService.authenticate(username, password);
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60);
            resp.sendRedirect("dashboard.jsp");
        } catch (InvalidInputException e) {
            resp.setContentType("text/html;charset=UTF-8");
            resp.getWriter().println("<!DOCTYPE html><html><head><title>Login Error</title><link rel='stylesheet' href='css/style.css'></head>"
                + "<body><main class='center-page'><section class='status-card error-card'><div class='status-icon'>!</div>"
                + "<h1>Login unsuccessful</h1><p>Invalid username or password. Please try again.</p><a class='btn primary' href='login.html'>Back to login</a></section></main></body></html>");
        }
    }
}
