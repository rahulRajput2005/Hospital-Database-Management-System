<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<%
    String pendingAction = (String) session.getAttribute("pendingAction");
    String sessionOTP    = (String) session.getAttribute("sessionOTP");
    if (pendingAction == null || sessionOTP == null) { response.sendRedirect("login.jsp"); return; }

    User logged = (User) session.getAttribute("loggedUser");
    if (!"REGISTER".equals(pendingAction) && logged == null) { response.sendRedirect("login.jsp"); return; }

    String sentTo = (String) session.getAttribute("otpSentTo");
    String cancelDest = "REGISTER".equals(pendingAction) ? "register.jsp" : "adminDashboard.jsp";
    if (logged != null && "doctor".equals(logged.getRole()))  cancelDest = "doctorDashboard.jsp";
    if (logged != null && "patient".equals(logged.getRole())) cancelDest = "patientDashboard.jsp";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><title>HMS — Verify OTP</title>
<%@ include file="theme.jsp" %>
<style>
    body { display: flex; justify-content: center; align-items: center; min-height: 100vh; background: var(--bg); }
    .otp-card {
        width: 400px; text-align: center;
        background: var(--surface); border: 1px solid var(--border);
        border-radius: 14px; padding: 40px 36px;
    }
    .otp-icon { font-size: 2.8rem; margin-bottom: 12px; }
    .otp-card h2 { font-size: 1.25rem; font-weight: 700; margin-bottom: 6px; }
    .otp-card .sub { font-size: 0.85rem; color: var(--text-dim); margin-bottom: 22px; line-height: 1.6; }
    .otp-card .sub strong { color: var(--purple); }
    .action-badge {
        display: inline-block; background: var(--purple-dim); color: var(--purple);
        font-size: 0.75rem; font-weight: 700; padding: 4px 14px;
        border-radius: 20px; letter-spacing: 0.06em; margin-bottom: 20px;
    }
    .otp-input {
        width: 100%; padding: 16px; text-align: center;
        font-size: 1.8rem; font-weight: 700; letter-spacing: 14px;
        background: var(--surface2); color: var(--purple);
        border: 2px solid var(--border); border-radius: 10px;
        outline: none; margin-bottom: 18px; text-transform: uppercase;
    }
    .otp-input:focus { border-color: var(--purple); }
    .cancel-link { display: block; margin-top: 14px; font-size: 0.85rem; color: var(--text-dim); text-decoration: none; }
    .cancel-link:hover { color: var(--red); }
</style>
</head>
<body>
<div class="otp-card">
    <div class="otp-icon">📧</div>
    <div class="action-badge"><%= pendingAction %></div>
    <h2>Email Verification</h2>
    <p class="sub">An OTP has been sent to<br><strong><%= sentTo %></strong><br>Enter it below to proceed.</p>

    <%
        String otpErr = (String) session.getAttribute("otpError");
        if (otpErr != null) { session.removeAttribute("otpError"); %>
            <div class="alert alert-error"><%= otpErr %></div>
    <% } %>

    <form action="confirmOTP.jsp" method="post">
        <input type="text" name="otp" class="otp-input" maxlength="6" placeholder="······" required autocomplete="off" />
        <button type="submit" class="btn btn-primary btn-block">✔ Verify &amp; Continue</button>
    </form>
    <a href="<%= cancelDest %>" class="cancel-link">✕ Cancel</a>
</div>
<script>
    document.querySelector(".otp-input").addEventListener("input", function(){ this.value = this.value.toUpperCase(); });
</script>
</body>
</html>
