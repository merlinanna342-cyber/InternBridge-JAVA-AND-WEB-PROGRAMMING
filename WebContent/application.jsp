<%@ page import="com.internship.model.User,com.internship.model.InternshipApplication,java.util.List" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
    List<String> opportunities = (List<String>) request.getAttribute("opportunities");
    List<InternshipApplication> applications =
            (List<InternshipApplication>) request.getAttribute("applications");
    String selectedOpportunity = (String) request.getAttribute("selectedOpportunity");
    InternshipApplication submittedApplication =
            (InternshipApplication) request.getAttribute("submittedApplication");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Internship Application | InternBridge</title>
<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="css/application.css">
</head>
<body class="dashboard-body">
<header class="dash-header">
  <div class="nav-wrap">
    <a class="brand" href="dashboard.jsp"><span class="brand-mark">IB</span><span>Intern<span>Bridge</span></span></a>
    <div class="user-menu"><div class="user-avatar"><%= escapeHtml(user.getUsername().substring(0, 1).toUpperCase()) %></div><div><b><%= escapeHtml(user.getUsername()) %></b><small><%= escapeHtml(user.getEmail()) %></small></div><a class="logout" href="LogoutServlet">Logout</a></div>
  </div>
</header>
<main class="application-page">
  <div class="application-breadcrumb"><a href="dashboard.jsp">Dashboard</a><span>/</span><span>Apply</span></div>
  <div class="application-layout">
   <div class="application-main">
    <section class="application-card">
    <% if (submittedApplication != null) { %>
      <div class="application-success">
        <div class="success-mark">✓</div>
        <span class="eyebrow">APPLICATION RECEIVED</span>
        <h1>You’re one step closer.</h1>
        <p>Your application for <strong><%= escapeHtml(submittedApplication.getOpportunity()) %></strong> has been submitted.</p>
        <a class="btn primary" href="dashboard.jsp">Return to dashboard</a>
      </div>
    <% } else { %>
      <div class="application-heading">
        <div class="application-heading-icon">✦</div>
        <div><span class="eyebrow">YOUR NEXT OPPORTUNITY</span><h1>Internship application</h1></div>
      </div>
      <p class="application-intro">Share a little about yourself. Your profile details are ready, so you can focus on what makes you a great fit.</p>
      <div class="application-steps" aria-label="Application progress">
        <div class="application-step active"><span>1</span><b>Your details</b></div>
        <i></i><div class="application-step"><span>2</span><b>Submit</b></div>
      </div>
      <form class="application-form" action="ApplicationServlet" method="post">
        <div class="application-section-title"><span>01</span><div><h2>Choose your opportunity</h2><p>Select the internship you want to apply for.</p></div></div>
        <div class="application-field">
          <label for="opportunity">Internship opportunity <em>Required</em></label>
          <select id="opportunity" name="opportunity" required>
            <% for (String opportunity : opportunities) { %>
              <option value="<%= escapeHtml(opportunity) %>" <%= opportunity.equals(selectedOpportunity) ? "selected" : "" %>><%= escapeHtml(opportunity) %></option>
            <% } %>
          </select>
          <span class="application-error"><%= escapeHtml((String) request.getAttribute("opportunityError")) %></span>
        </div>

        <div class="application-section-title"><span>02</span><div><h2>About you</h2><p>We’ll use these details to understand your background.</p></div></div>
        <div class="application-two-col">
          <div class="application-field"><label for="applicantName">Student name</label><input id="applicantName" type="text" value="<%= escapeHtml(user.getUsername()) %>" readonly><small>From your InternBridge profile</small></div>
          <div class="application-field"><label for="applicantEmail">Email address</label><input id="applicantEmail" type="email" value="<%= escapeHtml(user.getEmail()) %>" readonly><small>We’ll contact you here</small></div>
        </div>
        <div class="application-field">
          <label for="phone">Phone number <em>Required</em></label>
          <input id="phone" name="phone" type="tel" value="<%= escapeHtml((String) request.getAttribute("phone")) %>" autocomplete="tel" placeholder="+1 555 123 4567" required>
          <span class="application-error"><%= escapeHtml((String) request.getAttribute("phoneError")) %></span>
        </div>
        <div class="application-field">
          <label for="institution">School or institution <em>Required</em></label>
          <input id="institution" name="institution" type="text" maxlength="120" value="<%= escapeHtml((String) request.getAttribute("institution")) %>" placeholder="Your university or college" required>
          <span class="application-error"><%= escapeHtml((String) request.getAttribute("institutionError")) %></span>
        </div>
        <div class="application-two-col">
          <div class="application-field">
            <label for="degree">Degree or field of study <em>Required</em></label>
            <input id="degree" name="degree" type="text" maxlength="100" value="<%= escapeHtml((String) request.getAttribute("degree")) %>" placeholder="e.g. Computer Science" required>
            <span class="application-error"><%= escapeHtml((String) request.getAttribute("degreeError")) %></span>
          </div>
          <div class="application-field">
            <label for="graduationYear">Expected graduation <em>Required</em></label>
            <input id="graduationYear" name="graduationYear" type="number" min="<%= java.time.Year.now().getValue() %>" max="<%= java.time.Year.now().getValue() + 8 %>" value="<%= escapeHtml((String) request.getAttribute("graduationYear")) %>" placeholder="YYYY" required>
            <span class="application-error"><%= escapeHtml((String) request.getAttribute("graduationYearError")) %></span>
          </div>
        </div>

        <div class="application-section-title"><span>03</span><div><h2>Make your case</h2><p>Help us see what you’ll bring to this opportunity.</p></div></div>
        <div class="application-field">
          <label for="skills">Relevant skills <em>Required</em></label>
          <textarea id="skills" name="skills" rows="3" maxlength="1000" placeholder="For example: Java, teamwork, data analysis" required><%= escapeHtml((String) request.getAttribute("skills")) %></textarea>
          <span class="application-error"><%= escapeHtml((String) request.getAttribute("skillsError")) %></span>
        </div>
        <div class="application-field">
          <label for="motivation">Why are you interested? <em>Required</em></label>
          <textarea id="motivation" name="motivation" rows="5" maxlength="2000" placeholder="Tell us what excites you about this internship and what you hope to learn..." required><%= escapeHtml((String) request.getAttribute("motivation")) %></textarea>
          <span class="application-error"><%= escapeHtml((String) request.getAttribute("motivationError")) %></span>
        </div>
        <div class="application-submit">
          <span>🔒 Your application details are only shared for internship consideration.</span>
          <button class="btn primary" type="submit">Submit application <span>→</span></button>
        </div>
      </form>
    <% } %>
    </section>
    <% if (applications != null && !applications.isEmpty()) { %>
      <section class="previous-applications">
      <h2>Your applications</h2>
      <% for (InternshipApplication internshipApplication : applications) { %>
        <div><strong><%= escapeHtml(internshipApplication.getOpportunity()) %></strong><span>Submitted</span></div>
      <% } %>
      </section>
    <% } %>
   </div>
   <% if (submittedApplication == null) { %>
    <aside class="application-aside">
      <div class="application-aside-card">
        <span class="eyebrow">A GOOD PLACE TO START</span>
        <h2>Show them what makes you <span>you.</span></h2>
        <p>A thoughtful application is your first step toward meaningful experience.</p>
        <div class="application-aside-divider"></div>
        <div class="application-tip"><span>✓</span><div><strong>Be specific</strong><small>Share skills that match the role.</small></div></div>
        <div class="application-tip"><span>✓</span><div><strong>Be yourself</strong><small>Tell us what you’re curious about.</small></div></div>
        <div class="application-tip"><span>✓</span><div><strong>Take your time</strong><small>You can review everything before submitting.</small></div></div>
      </div>
      <div class="application-aside-note"><span>Need a hand?</span><p>Head back to your dashboard to explore the internship paths.</p><a href="dashboard.jsp">Go to dashboard →</a></div>
    </aside>
   <% } %>
  </div>
</main>
</body>
</html>
