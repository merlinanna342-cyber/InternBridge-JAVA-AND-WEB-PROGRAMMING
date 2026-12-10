<%@ page import="com.internship.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard | InternBridge</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="dashboard-body">
<header class="dash-header">
  <div class="nav-wrap">
    <a class="brand" href="dashboard.jsp"><span class="brand-mark">IB</span><span>Intern<span>Bridge</span></span></a>
    <div class="user-menu"><div class="user-avatar"><%= user.getUsername().substring(0,1).toUpperCase() %></div><div><b><%= user.getUsername() %></b><small><%= user.getEmail() %></small></div><a class="logout" href="LogoutServlet">Logout</a></div>
  </div>
</header>
<main class="dashboard">
  <section class="welcome-row">
    <div><span class="eyebrow">STUDENT DASHBOARD</span><h1>Welcome back, <%= user.getUsername() %> 👋</h1><p>Your account is active. Explore internship paths and prepare for your next opportunity.</p></div>
    <div class="profile-chip"><span>●</span> Profile active</div>
  </section>
  <section class="dashboard-grid">
    <div class="main-column">
      <div class="dashboard-card profile-card"><div class="card-title"><div><span class="eyebrow">ACCOUNT</span><h2>Your profile</h2></div><span class="verified">✓ Verified</span></div>
        <div class="profile-details"><div class="big-avatar"><%= user.getUsername().substring(0,1).toUpperCase() %></div><div><h3><%= user.getUsername() %></h3><p><%= user.getEmail() %></p><span class="tag">Student account</span></div></div>
        <div class="profile-progress"><div><span>Profile readiness</span><b>75%</b></div><div class="bar"><i></i></div><small>Complete your professional profile when you are ready to apply.</small></div>
      </div>
      <div class="dashboard-card"><div class="card-title"><div><span class="eyebrow">RECOMMENDED</span><h2>Internship opportunities</h2></div><span class="section-note">3 paths</span></div>
        <div class="opportunity-list">
          <article><div class="opp-icon purple">⌘</div><div class="opp-info"><h3>Software Development Intern</h3><p>Java • Web Development • Problem Solving</p><span class="tag">Technology</span></div><a class="btn primary apply-btn" href="ApplicationServlet?opportunity=Software%20Development%20Intern">Apply</a></article>
          <article><div class="opp-icon blue">▦</div><div class="opp-info"><h3>Data Analytics Intern</h3><p>Data • Reporting • Business Insights</p><span class="tag">Analytics</span></div><a class="btn primary apply-btn" href="ApplicationServlet?opportunity=Data%20Analytics%20Intern">Apply</a></article>
          <article><div class="opp-icon green">◎</div><div class="opp-info"><h3>Digital Marketing Intern</h3><p>Content • Campaigns • Social Media</p><span class="tag">Marketing</span></div><a class="btn primary apply-btn" href="ApplicationServlet?opportunity=Digital%20Marketing%20Intern">Apply</a></article>
        </div>
      </div>
    </div>
    <aside class="side-column">
      <div class="dashboard-card journey-card"><span class="eyebrow">YOUR JOURNEY</span><h2>Next steps</h2><div class="journey-step done"><b>01</b><div><strong>Account created</strong><small>Registration completed</small></div><span>✓</span></div><div class="journey-step done"><b>02</b><div><strong>Secure login</strong><small>Credentials verified</small></div><span>✓</span></div><div class="journey-step"><b>03</b><div><strong>Explore opportunities</strong><small>Review suitable internship paths</small></div><span>→</span></div><div class="journey-step"><b>04</b><div><strong>Prepare to apply</strong><small>Build your profile and resume</small></div><span>→</span></div></div>
      <div class="dashboard-card help-card"><div class="help-icon">?</div><h3>Need help?</h3><p>Use the application form to share your details and apply to an internship.</p><a href="ApplicationServlet">Start an application →</a></div>
    </aside>
  </section>
</main>
<footer><div class="footer-brand">InternBridge</div><p>Internship Registration System • Session-protected student dashboard</p></footer>
</body>
</html>
