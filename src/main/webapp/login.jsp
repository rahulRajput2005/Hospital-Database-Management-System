<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("loggedUser") != null) {
        com.model.User u = (com.model.User) session.getAttribute("loggedUser");
        if ("admin".equals(u.getRole()))   { response.sendRedirect("adminDashboard.jsp"); return; }
        if ("doctor".equals(u.getRole()))  { response.sendRedirect("doctorDashboard.jsp"); return; }
        if ("patient".equals(u.getRole())) { response.sendRedirect("patientDashboard.jsp"); return; }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><title>HMS — Login</title>
<%@ include file="theme.jsp" %>
<style>
    body { display: flex; justify-content: center; align-items: center; min-height: 100vh; background: var(--bg); }
    .login-wrap { width: 400px; }
    .login-logo { text-align: center; margin-bottom: 30px; }
    .login-logo .cross { font-size: 2.4rem; }
    .login-logo h1 { font-size: 1.6rem; font-weight: 800; color: var(--text); }
    .login-logo h1 span { color: var(--purple); }
    .login-logo p { font-size: 0.85rem; color: var(--text-dim); margin-top: 4px; }
    .login-card { background: var(--surface); border: 1px solid var(--border); border-radius: 14px; padding: 36px 34px; }
    .login-card h2 { font-size: 1.15rem; font-weight: 700; color: var(--text); margin-bottom: 22px; }
    .register-link { text-align: center; margin-top: 18px; font-size: 0.87rem; color: var(--text-dim); }
    .register-link a { color: var(--purple); text-decoration: none; font-weight: 600; }
    .register-link a:hover { text-decoration: underline; }
</style>
</head>
<body>
<div class="login-wrap">
    <div class="login-logo">
        <div class="cross">🏥</div>
        <h1>Hospital <span>HMS</span></h1>
        <p>Management System</p>
    </div>
    <div class="login-card">
        <h2>Sign In</h2>
        <%
            String err = (String) session.getAttribute("loginError");
            String suc = (String) session.getAttribute("regSuccess");
            if (err != null) { session.removeAttribute("loginError"); %>
                <div class="alert alert-error"><%= err %></div>
            <% }
            if (suc != null) { session.removeAttribute("regSuccess"); %>
                <div class="alert alert-success"><%= suc %></div>
            <% } %>
        <form action="check.jsp" method="post">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter your email" required />
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required />
            </div>
            <button type="submit" class="btn btn-primary btn-block" style="margin-top:8px;">Sign In</button>
        </form>
        <div class="register-link">
            New patient? <a href="register.jsp">Register here</a>
        </div>
    </div>
</div>
</body>
</html>
 