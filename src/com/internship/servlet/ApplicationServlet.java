package com.internship.servlet;

import com.internship.model.InternshipApplication;
import com.internship.model.User;
import com.internship.service.ApplicationService;
import java.io.IOException;
import java.time.Year;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ApplicationServlet extends HttpServlet {
    private static final List<String> OPPORTUNITIES = Arrays.asList(
            "Software Development Intern",
            "Data Analytics Intern",
            "Digital Marketing Intern");
    private final ApplicationService applicationService = new ApplicationService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getLoggedInUser(req, resp);
        if (user == null) return;

        String opportunity = req.getParameter("opportunity");
        if (opportunity == null || opportunity.trim().isEmpty()) {
            opportunity = OPPORTUNITIES.get(0);
        } else if (!OPPORTUNITIES.contains(opportunity)) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown internship opportunity.");
            return;
        }

        req.setAttribute("opportunities", OPPORTUNITIES);
        req.setAttribute("selectedOpportunity", opportunity);
        req.setAttribute("applications", applicationService.findByUsername(user.getUsername()));
        Object submittedApplication = req.getSession().getAttribute("submittedApplication");
        if (submittedApplication instanceof InternshipApplication) {
            req.setAttribute("submittedApplication", submittedApplication);
            req.getSession().removeAttribute("submittedApplication");
        }
        req.getRequestDispatcher("/application.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getLoggedInUser(req, resp);
        if (user == null) return;

        req.setCharacterEncoding("UTF-8");
        String opportunity = trim(req.getParameter("opportunity"));
        String phone = trim(req.getParameter("phone"));
        String institution = trim(req.getParameter("institution"));
        String degree = trim(req.getParameter("degree"));
        String graduationYearValue = trim(req.getParameter("graduationYear"));
        String skills = trim(req.getParameter("skills"));
        String motivation = trim(req.getParameter("motivation"));

        int graduationYear = 0;
        boolean valid = true;
        if (!OPPORTUNITIES.contains(opportunity)) {
            req.setAttribute("opportunityError", "Select an available internship.");
            valid = false;
        }
        if (!phone.matches("[0-9+() .-]{7,20}")
                || phone.replaceAll("[^0-9]", "").length() < 7) {
            req.setAttribute("phoneError", "Enter a valid phone number.");
            valid = false;
        }
        if (institution.isEmpty() || institution.length() > 120) {
            req.setAttribute("institutionError", "Enter your school or institution (up to 120 characters).");
            valid = false;
        }
        if (degree.isEmpty() || degree.length() > 100) {
            req.setAttribute("degreeError", "Enter your degree or field of study (up to 100 characters).");
            valid = false;
        }
        try {
            graduationYear = Integer.parseInt(graduationYearValue);
            int currentYear = Year.now().getValue();
            if (graduationYear < currentYear || graduationYear > currentYear + 8) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            req.setAttribute("graduationYearError", "Enter a graduation year from "
                    + Year.now().getValue() + " to " + (Year.now().getValue() + 8) + ".");
            valid = false;
        }
        if (skills.isEmpty() || skills.length() > 1000) {
            req.setAttribute("skillsError", "List your relevant skills (up to 1000 characters).");
            valid = false;
        }
        if (motivation.isEmpty() || motivation.length() > 2000) {
            req.setAttribute("motivationError", "Tell us why you are interested (up to 2000 characters).");
            valid = false;
        }

        if (!valid) {
            req.setAttribute("opportunities", OPPORTUNITIES);
            req.setAttribute("selectedOpportunity", opportunity);
            req.setAttribute("phone", phone);
            req.setAttribute("institution", institution);
            req.setAttribute("degree", degree);
            req.setAttribute("graduationYear", graduationYearValue);
            req.setAttribute("skills", skills);
            req.setAttribute("motivation", motivation);
            req.setAttribute("applications", applicationService.findByUsername(user.getUsername()));
            req.getRequestDispatcher("/application.jsp").forward(req, resp);
            return;
        }

        InternshipApplication application = new InternshipApplication(
                user.getUsername(), opportunity, phone, institution, degree,
                graduationYear, skills, motivation);
        applicationService.submit(application);
        req.getSession().setAttribute("submittedApplication", application);
        resp.sendRedirect("ApplicationServlet?opportunity=" + encodeQueryValue(opportunity));
    }

    private User getLoggedInUser(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login.html");
            return null;
        }
        return user;
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private String encodeQueryValue(String value) throws IOException {
        return java.net.URLEncoder.encode(value, "UTF-8");
    }
}
