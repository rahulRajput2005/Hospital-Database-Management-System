<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% if (session.getAttribute("loggedUser") != null) { response.sendRedirect("patientDashboard.jsp"); return; } %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><title>HMS — Register</title>
<%@ include file="theme.jsp" %>
<style>
    body { display: flex; justify-content: center; align-items: center; min-height: 100vh; background: var(--bg); padding: 30px 0; }
    .reg-wrap { width: 440px; }
    .reg-logo { text-align: center; margin-bottom: 24px; }
    .reg-logo h1 { font-size: 1.4rem; font-weight: 800; color: var(--text); }
    .reg-logo h1 span { color: var(--purple); }
    .reg-logo p { font-size: 0.85rem; color: var(--text-dim); margin-top: 3px; }
    .reg-card { background: var(--surface); border: 1px solid var(--border); border-radius: 14px; padding: 34px; }
    .reg-card h2 { font-size: 1.1rem; font-weight: 700; margin-bottom: 6px; }
    .reg-card .sub { font-size: 0.83rem; color: var(--text-dim); margin-bottom: 20px; }
    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
    .login-link { text-align: center; margin-top: 16px; font-size: 0.87rem; color: var(--text-dim); }
    .login-link a { color: var(--purple); text-decoration: none; font-weight: 600; }
    .login-link a:hover { text-decoration: underline; }
</style>
</head>
<body>
<div class="reg-wrap">
    <div class="reg-logo">
        <h1>Hospital <span>HMS</span></h1>
        <p>Patient Registration</p>
    </div>
    <div class="reg-card">
        <h2>Create Account</h2>
        <p class="sub">📧 An OTP will be sent to your email to verify your account.</p>

        <%
            String err = (String) session.getAttribute("registerError");
            if (err != null) { session.removeAttribute("registerError"); %>
                <div class="alert alert-error"><%= err %></div>
        <% } %>

        <form action="registerAction.jsp" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" placeholder="Your full name" required />
                </div>
                <div class="form-group">
                    <label>Age</label>
                    <input type="number" name="age" placeholder="Age" min="1" max="120" required />
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Gender</label>
                    <select name="gender" required>
                        <option value="">Select</option>
                        <option>Male</option>
                        <option>Female</option>
                        <option>Other</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Blood Group</label>
                    <select name="bloodGroup" required>
                        <option value="">Select</option>
                        <option>A+</option><option>A-</option>
                        <option>B+</option><option>B-</option>
                        <option>AB+</option><option>AB-</option>
                        <option>O+</option><option>O-</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" placeholder="10-digit phone number" required />
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="you@email.com" required />
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Create password" required />
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPassword" placeholder="Repeat password" required />
                </div>
            </div>
            <button type="submit" class="btn btn-primary btn-block" style="margin-top:6px;">Send OTP & Register →</button>
        </form>
        <div class="login-link">Already have an account? <a href="login.jsp">Login here</a></div>
    </div>
</div>
</body>
</html>
