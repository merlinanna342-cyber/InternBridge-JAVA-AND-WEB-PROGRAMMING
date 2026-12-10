package com.internship.servlet;

import com.internship.model.User;
import com.internship.service.ApplicationService;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AdminReviewServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !(session.getAttribute("user") instanceof User)) {
            resp.sendRedirect("login.html");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Administrator access is required.");
            return;
        }

        String applicationId = req.getParameter("applicationId");
        String status = req.getParameter("status");
        if (applicationId == null || applicationId.trim().isEmpty()
                || status == null || status.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "An application and status are required.");
            return;
        }

        try {
            if (!ApplicationService.updateStatus(applicationId.trim(), status.trim())) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "The application could not be found.");
                return;
            }
        } catch (IllegalArgumentException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
            return;
        }
        resp.sendRedirect("admin.jsp?updated=true");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("admin.jsp");
    }
}
