<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<%  User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; } %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — Add Doctor</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="adminDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Admin</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= admin.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">Overview</div>
    <a href="adminDashboard.jsp">🏠&nbsp; Dashboard</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Doctors</div>
    <a href="addDoctor.jsp" class="active">➕&nbsp; Add Doctor</a>
    <a href="updateDoctor.jsp">✏️&nbsp; Update Doctor</a>
    <a href="deleteDoctor.jsp">🗑️&nbsp; Delete Doctor</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Records</div>
    <a href="allPatients.jsp">👥&nbsp; All Patients</a>
    <a href="allAppointments.jsp">📅&nbsp; All Appointments</a>
</div>
<div class="main">
    <div class="page-header"><h2>Add New Doctor</h2><p>Fill in the details to onboard a new doctor.</p></div>
    <div class="form-card">
        <h3>Doctor Information</h3>
        <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
            if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
            if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
        <form action="addDoctorAction.jsp" method="post">
            <div class="form-group"><label>Full Name</label><input type="text" name="name" placeholder="Dr. Full Name" required/></div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group"><label>Age</label><input type="number" name="age" min="24" max="80" placeholder="Age" required/></div>
                <div class="form-group"><label>Gender</label>
                    <select name="gender" required><option value="">Select</option><option>Male</option><option>Female</option><option>Other</option></select>
                </div>
            </div>
            <div class="form-group"><label>Specialization</label>
                <select name="specialization" required>
                    <option value="">Select Specialization</option>
                    <option>Cardiologist</option><option>Neurologist</option><option>Orthopedic</option>
                    <option>Dermatologist</option><option>Pediatrician</option><option>Psychiatrist</option>
                    <option>Gynecologist</option><option>General Physician</option><option>ENT Specialist</option>
                    <option>Ophthalmologist</option><option>Dentist</option><option>Radiologist</option>
                </select>
            </div>
            <div class="form-group"><label>Phone</label><input type="text" name="phone" placeholder="10-digit phone" required/></div>
            <div class="form-group"><label>Email</label><input type="email" name="email" placeholder="doctor@hospital.com" required/></div>
            <div class="form-group"><label>Password</label><input type="password" name="password" placeholder="Set login password" required/></div>
            <button type="submit" class="btn btn-primary btn-block">Send OTP & Add Doctor →</button>
        </form>
    </div>
</div>
</body>
</html>
