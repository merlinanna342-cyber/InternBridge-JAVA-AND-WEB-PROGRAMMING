package com.internship.servlet;

import com.internship.model.InternshipApplication;
import com.internship.model.User;
import com.internship.service.ApplicationService;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.format.DateTimeFormatter;

public class AdminExportServlet extends HttpServlet {
    private static final DateTimeFormatter DATE_FORMAT = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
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

        resp.setContentType("text/csv;charset=UTF-8");
        resp.setHeader("Content-Disposition", "attachment; filename=\"internbridge-applications.csv\"");
        resp.getWriter().write("\uFEFF");
        resp.getWriter().println("Applicant name,Email,Username,Role,Company,University,Course,Work mode,Status,Submitted at,Status updated at");
        for (InternshipApplication application : ApplicationService.getAll()) {
            writeRow(resp, application);
        }
    }

    private void writeRow(HttpServletResponse resp, InternshipApplication application) throws IOException {
        String[] values = {
            application.getApplicantName(),
            application.getApplicantEmail(),
            application.getApplicantUsername(),
            application.getRole(),
            application.getCompany(),
            application.getUniversity(),
            application.getCourse(),
            application.getWorkMode(),
            application.getStatus(),
            application.getSubmittedAt().format(DATE_FORMAT),
            application.getStatusUpdatedAt().format(DATE_FORMAT)
        };
        StringBuilder row = new StringBuilder();
        for (String value : values) {
            if (row.length() > 0) row.append(',');
            row.append(csvCell(value));
        }
        resp.getWriter().println(row);
    }

    private String csvCell(String value) {
        String safeValue = value == null ? "" : value;
        int firstVisible = 0;
        while (firstVisible < safeValue.length() && Character.isWhitespace(safeValue.charAt(firstVisible))) {
            firstVisible++;
        }
        if (firstVisible < safeValue.length() && "=+-@".indexOf(safeValue.charAt(firstVisible)) >= 0) {
            safeValue = "'" + safeValue;
        }
        return "\"" + safeValue.replace("\"", "\"\"") + "\"";
    }
}
