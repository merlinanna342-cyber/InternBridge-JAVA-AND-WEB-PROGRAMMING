<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.internship.model.User,com.internship.model.InternshipApplication,com.internship.service.ApplicationService,com.internship.service.UserService,java.util.List,java.util.ArrayList,java.util.Locale,java.time.LocalDateTime,java.time.format.DateTimeFormatter" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;").replace("<", "&lt;")
            .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }

    private String selectedStatus(String current, String option) {
        return option.equals(current) ? " selected" : "";
    }

    private String statusClass(String status) {
        return status.toLowerCase().replace(" ", "-");
    }

    private String formatDate(LocalDateTime date) {
        return date.format(DateTimeFormatter.ofPattern("MMM d, yyyy · h:mm a", Locale.ENGLISH));
    }

    private String selectedFilter(String current, String option) {
        return option.equals(current) ? " selected" : "";
    }
%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.html"); return; }
    if (!"ADMIN".equals(user.getRole())) { response.sendRedirect("dashboard.jsp"); return; }
    List<InternshipApplication> applications = ApplicationService.getAll();
    int pendingCount = 0;
    for (InternshipApplication studentApplication : applications) {
        if ("Pending".equals(studentApplication.getStatus())) pendingCount++;
    }
    int inReviewCount = ApplicationService.countByStatus("In review");
    int shortlistedCount = ApplicationService.countByStatus("Shortlisted");
    int studentCount = new UserService().getRegisteredStudentCount();
    int currentHour = java.time.LocalTime.now().getHour();
    String greeting = currentHour < 12 ? "Good morning" : currentHour < 18 ? "Good afternoon" : "Good evening";
    String searchQuery = request.getParameter("q") == null ? "" : request.getParameter("q").trim();
    String requestedStatus = request.getParameter("status");
    String statusFilter = "Pending".equals(requestedStatus) || "In review".equals(requestedStatus)
        || "Shortlisted".equals(requestedStatus) || "Rejected".equals(requestedStatus)
        ? requestedStatus : "";
    String normalizedQuery = searchQuery.toLowerCase(Locale.ROOT);
    List<InternshipApplication> visibleApplications = new ArrayList<InternshipApplication>();
    for (InternshipApplication studentApplication : applications) {
        boolean matchesStatus = statusFilter.isEmpty() || statusFilter.equals(studentApplication.getStatus());
        String searchable = (studentApplication.getApplicantName() + " " + studentApplication.getApplicantEmail()
            + " " + studentApplication.getApplicantUsername() + " " + studentApplication.getRole()
            + " " + studentApplication.getCompany()).toLowerCase(Locale.ROOT);
        if (matchesStatus && (normalizedQuery.isEmpty() || searchable.contains(normalizedQuery))) {
            visibleApplications.add(studentApplication);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | InternBridge</title>
<link rel="stylesheet" href="css/style.css">
<style>
.admin-dashboard{padding-top:34px}.admin-dashboard .welcome-row{padding:32px;border:1px solid #e8e7f1;border-radius:22px;background:radial-gradient(circle at 90% 5%,rgba(117,98,255,.15),transparent 30%),linear-gradient(115deg,#fff,#f8f7ff);box-shadow:0 16px 38px rgba(35,27,76,.06)}.admin-dashboard .welcome-row h1{font-size:34px;letter-spacing:-1px}.admin-dashboard .admin-stats{gap:18px}.admin-dashboard .stat-card{position:relative;overflow:hidden;border-radius:18px;padding:23px;transition:transform .18s,box-shadow .18s}.admin-dashboard .stat-card:hover{transform:translateY(-3px);box-shadow:0 16px 34px rgba(35,27,76,.1)}.admin-dashboard .stat-card:after{position:absolute;right:-23px;bottom:-35px;width:90px;height:90px;border-radius:50%;background:rgba(107,87,245,.07);content:""}.admin-dashboard .stat-card strong{font-size:32px}.review-section{margin:24px 0}.review-toolbar{display:flex;justify-content:space-between;align-items:center;gap:14px;margin:8px 0 18px}.review-filters{display:flex;flex:1;gap:10px;align-items:center}.review-filters input,.review-filters select{min-height:42px;padding:10px 12px;border:1px solid #e1dfec;border-radius:10px;background:#fff;color:#292642}.review-filters input{width:min(100%,360px)}.review-filters button,.export-link{display:inline-flex;min-height:42px;align-items:center;justify-content:center;padding:10px 15px;border:0;border-radius:10px;background:#6857f5;color:#fff;font-weight:700;cursor:pointer}.export-link{background:#eff0ff;color:#5343d5}.review-item{display:grid;grid-template-columns:minmax(175px,1.1fr) minmax(160px,1fr) minmax(150px,.9fr) minmax(190px,1fr);align-items:center;gap:16px;padding:18px 0;border-top:1px solid #e8e7f1}.review-item:first-child{border-top:0}.review-applicant strong,.review-applicant small,.review-role strong,.review-role small{display:block}.review-applicant small,.review-role small{margin-top:5px;color:#77758b;overflow-wrap:anywhere}.review-meta{display:block;margin-top:6px;color:#77758b;font-size:11px}.review-status-pill{display:inline-flex;width:max-content;padding:6px 10px;border-radius:8px;background:#f0efff;color:#5f4fe0;font-size:12px;font-weight:700}.review-status-pill.shortlisted{background:#e9f9f0;color:#16834e}.review-status-pill.rejected{background:#fff0f0;color:#c44040}.review-status-pill.in-review{background:#fff7e8;color:#aa6c10}.review-action{display:flex;gap:8px;align-items:center}.review-action select{min-width:112px;padding:9px;border:1px solid #e1dfec;border-radius:8px;background:#fff;color:#292642}.review-action button{padding:10px 13px;border:0;border-radius:8px;background:#6857f5;color:white;font-weight:700;cursor:pointer}.review-action button:hover,.review-filters button:hover{background:#5343d5}.review-notice{padding:12px 16px;margin:16px 0;border-radius:10px;background:#e9f9f0;color:#16834e}.review-empty{padding:25px 0;color:#77758b}.admin-stats .stat-card strong{font-size:28px}.visually-hidden{position:absolute;width:1px;height:1px;padding:0;margin:-1px;overflow:hidden;clip:rect(0,0,0,0);white-space:nowrap;border:0}@media(max-width:900px){.review-item{grid-template-columns:1fr 1fr}.review-action{grid-column:1/-1}}@media(max-width:700px){.admin-dashboard .admin-stats{grid-template-columns:repeat(2,minmax(0,1fr))}.admin-dashboard .admin-grid{grid-template-columns:1fr}}@media(max-width:620px){.review-item{grid-template-columns:1fr}.review-toolbar,.review-filters{align-items:stretch;flex-direction:column}.review-filters input{width:100%}.admin-dashboard .welcome-row{padding:24px}.admin-dashboard .welcome-row h1{font-size:28px}}
</style>
</head>
<body class="dashboard-body admin-body">
<header class="dash-header"><div class="nav-wrap"><a class="brand" href="admin.jsp"><span class="brand-mark">IB</span><span>Intern<span>Bridge</span></span></a><div class="user-menu"><div class="user-avatar admin-avatar">A</div><div><b>Administrator</b><small><%= escapeHtml(user.getEmail()) %></small></div><a class="logout" href="LogoutServlet">Logout</a></div></div></header>
<main class="dashboard admin-dashboard">
  <section class="welcome-row"><div><span class="eyebrow">ADMINISTRATION</span><h1><%= greeting %>, Admin.</h1><p>Review student applications, track progress and keep internship listings current.</p></div><div class="profile-chip admin-chip"><span>●</span> System online</div></section>
  <section class="admin-stats">
    <div class="stat-card"><span>REGISTERED STUDENTS</span><strong><%= studentCount %></strong><small>Student accounts</small></div>
    <div class="stat-card"><span>TOTAL APPLICATIONS</span><strong><%= applications.size() %></strong><small>Student submissions</small></div>
    <div class="stat-card"><span>AWAITING REVIEW</span><strong><%= pendingCount %></strong><small><%= inReviewCount %> currently in review</small></div>
    <div class="stat-card"><span>SHORTLISTED</span><strong><%= shortlistedCount %></strong><small>Positive review outcomes</small></div>
  </section>
  <% if ("true".equals(request.getParameter("updated"))) { %>
  <div class="review-notice" role="status">Application review status updated.</div>
  <% } %>
  <section class="dashboard-card review-section" id="applications">
    <div class="card-title"><div><span class="eyebrow">STUDENT REVIEW</span><h2>Application review queue</h2></div><span class="section-note"><%= visibleApplications.size() %> of <%= applications.size() %> shown</span></div>
    <div class="review-toolbar">
      <form class="review-filters" action="admin.jsp#applications" method="get">
        <label class="visually-hidden" for="application-search">Search applicants and roles</label>
        <input id="application-search" type="search" name="q" value="<%= escapeHtml(searchQuery) %>" placeholder="Search name, email, role or company">
        <label class="visually-hidden" for="application-status-filter">Filter by status</label>
        <select id="application-status-filter" name="status">
          <option value="">All statuses</option>
          <option value="Pending"<%= selectedFilter(statusFilter, "Pending") %>>Pending</option>
          <option value="In review"<%= selectedFilter(statusFilter, "In review") %>>In review</option>
          <option value="Shortlisted"<%= selectedFilter(statusFilter, "Shortlisted") %>>Shortlisted</option>
          <option value="Rejected"<%= selectedFilter(statusFilter, "Rejected") %>>Rejected</option>
        </select>
        <button type="submit">Filter</button>
      </form>
      <a class="export-link" href="AdminExportServlet">Export CSV</a>
    </div>
    <% if (applications.isEmpty()) { %>
    <p class="review-empty">No student applications have been submitted yet. New applications will appear here for review.</p>
    <% } else if (visibleApplications.isEmpty()) { %>
    <p class="review-empty">No applications match these filters. <a href="admin.jsp#applications">Clear filters</a></p>
    <% } else { %>
    <div class="review-table">
      <% for (InternshipApplication studentApplication : visibleApplications) { %>
      <article class="review-item">
        <div class="review-applicant"><strong><%= escapeHtml(studentApplication.getApplicantName()) %></strong><small><%= escapeHtml(studentApplication.getApplicantEmail()) %></small><small>Account: <%= escapeHtml(studentApplication.getApplicantUsername()) %></small><small class="review-meta">Submitted <%= escapeHtml(formatDate(studentApplication.getSubmittedAt())) %></small></div>
        <div class="review-role"><strong><%= escapeHtml(studentApplication.getRole()) %></strong><small><%= escapeHtml(studentApplication.getCompany()) %></small></div>
        <div><span class="review-status-pill <%= statusClass(studentApplication.getStatus()) %>"><%= escapeHtml(studentApplication.getStatus()) %></span><small style="display:block;margin-top:7px;color:#77758b"><%= escapeHtml(studentApplication.getUniversity()) %> · <%= escapeHtml(studentApplication.getCourse()) %> · <%= escapeHtml(studentApplication.getWorkMode()) %></small><small class="review-meta">Updated <%= escapeHtml(formatDate(studentApplication.getStatusUpdatedAt())) %></small></div>
        <form class="review-action" action="AdminReviewServlet" method="post">
          <input type="hidden" name="applicationId" value="<%= escapeHtml(studentApplication.getId()) %>">
          <label class="visually-hidden" for="status-<%= escapeHtml(studentApplication.getId()) %>">Review status for <%= escapeHtml(studentApplication.getApplicantName()) %></label>
          <select id="status-<%= escapeHtml(studentApplication.getId()) %>" name="status">
            <option value="Pending"<%= selectedStatus(studentApplication.getStatus(), "Pending") %>>Pending</option>
            <option value="In review"<%= selectedStatus(studentApplication.getStatus(), "In review") %>>In review</option>
            <option value="Shortlisted"<%= selectedStatus(studentApplication.getStatus(), "Shortlisted") %>>Shortlisted</option>
            <option value="Rejected"<%= selectedStatus(studentApplication.getStatus(), "Rejected") %>>Rejected</option>
          </select>
          <button type="submit">Save</button>
        </form>
      </article>
      <% } %>
    </div>
    <% } %>
  </section>
  <section class="admin-grid">
    <div class="dashboard-card"><div class="card-title"><div><span class="eyebrow">REVIEW WORKFLOW</span><h2>Next actions</h2></div></div><div class="admin-actions"><a href="#applications">Review pending applications (<%= pendingCount %>)</a><a href="#listings">Check published opportunities</a><a href="home.html#opportunities">Preview student portal</a><a href="dashboard.jsp">Student view</a></div></div>
    <div class="dashboard-card"><div class="card-title"><div><span class="eyebrow">REVIEW GUIDE</span><h2>Application statuses</h2></div></div><div class="review-list"><div><span class="review-status pending">Pending</span><div><b>Needs review</b><small>New student submission</small></div></div><div><span class="review-status review">In review</span><div><b>Being assessed</b><small>Application is under consideration</small></div></div><div><span class="review-status">Shortlisted / Rejected</span><div><b>Decision recorded</b><small>Update the status from the review queue</small></div></div></div></div>
  </section>
  <section id="listings" class="dashboard-card listings-card"><div class="card-title"><div><span class="eyebrow">OPPORTUNITY MANAGEMENT</span><h2>Active listings</h2></div><span class="section-note">9 published</span></div><div class="listing-table"><div class="listing-row listing-head"><span>ROLE</span><span>DOMAIN</span><span>COMPANY</span><span>STATUS</span></div><div class="listing-row"><b>Software Development Intern</b><span>Technology</span><span>TechNova Solutions</span><em>Open</em></div><div class="listing-row"><b>Cybersecurity Intern</b><span>Security</span><span>SecureSphere Labs</span><em>Open</em></div><div class="listing-row"><b>Cloud &amp; DevOps Intern</b><span>Cloud</span><span>SkyGrid Cloud</span><em>Open</em></div><div class="listing-row"><b>Financial Research Intern</b><span>Finance</span><span>Meridian Capital</span><em>Open</em></div></div></section>
</main>
<footer><div class="footer-brand">InternBridge</div><p>Administration console • Role-protected access</p></footer>
</body>
</html>
