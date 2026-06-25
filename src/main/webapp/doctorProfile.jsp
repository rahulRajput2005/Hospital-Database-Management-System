<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<% User doctor=(User)session.getAttribute("loggedUser"); if(doctor==null||!"doctor".equals(doctor.getRole())){response.sendRedirect("login.jsp");return;} %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — My Profile</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="doctorDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Doctor</a>
    <div class="navbar-right"><span class="navbar-user">🩺 Dr. <%= doctor.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">My Panel</div>
    <a href="doctorDashboard.jsp">📅&nbsp; My Appointments</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">My Profile</div>
    <a href="doctorProfile.jsp" class="active">👤&nbsp; View Profile</a>
</div>
<div class="main">
    <div class="page-header"><h2>My Profile</h2><p>Your account details — contact admin to make changes.</p></div>
    <div class="form-card">
        <h3>Doctor Information</h3>
        <table class="info-table" style="margin-top:8px;">
            <tr><td class="info-label">ID</td><td class="info-value"><%= doctor.getId() %></td></tr>
            <tr><td class="info-label">Name</td><td class="info-value">Dr. <%= doctor.getName() %></td></tr>
            <tr><td class="info-label">Specialization</td><td class="info-value"><span class="badge badge-scheduled"><%= doctor.getSpecialization() %></span></td></tr>
            <tr><td class="info-label">Age</td><td class="info-value"><%= doctor.getAge() %></td></tr>
            <tr><td class="info-label">Gender</td><td class="info-value"><%= doctor.getGender() %></td></tr>
            <tr><td class="info-label">Phone</td><td class="info-value"><%= doctor.getPhone() %></td></tr>
            <tr><td class="info-label">Email</td><td class="info-value"><%= doctor.getEmail() %></td></tr>
        </table>
        <div class="alert alert-info" style="margin-top:18px;font-size:0.84rem;">
            To update your profile details, please contact the hospital administrator.
        </div>
    </div>
</div>
</body>
</html>
