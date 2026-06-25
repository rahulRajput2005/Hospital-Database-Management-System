<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.model.User, java.util.List" %>
<%
    User patient = (User) session.getAttribute("loggedUser");
    if (patient==null||!"patient".equals(patient.getRole())) { response.sendRedirect("login.jsp"); return; }
    List<User> doctors = new UserDAO().getAllDoctorsForDropdown();
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — Book Appointment</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="patientDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Patient</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= patient.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">My Panel</div>
    <a href="patientDashboard.jsp">📅&nbsp; My Appointments</a>
    <a href="bookAppointment.jsp" class="active">➕&nbsp; Book Appointment</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">My Profile</div>
    <a href="patientProfile.jsp">👤&nbsp; View / Edit Profile</a>
</div>
<div class="main">
    <div class="page-header"><h2>Book Appointment</h2><p>Choose a doctor and schedule your visit.</p></div>
    <div class="form-card">
        <h3>Appointment Details</h3>
        <%  String err=(String)session.getAttribute("errorMsg");
            if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
        <form action="bookAppointmentAction.jsp" method="post">
            <div class="form-group">
                <label>Select Doctor</label>
                <select name="doctorId" required>
                    <option value="">-- Choose a Doctor --</option>
                    <% for(User d : doctors) { %>
                        <option value="<%= d.getId() %>">Dr. <%= d.getName() %> — <%= d.getSpecialization() %></option>
                    <% } %>
                </select>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group">
                    <label>Date</label>
                    <input type="date" name="date" required
                           min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>"/>
                </div>
                <div class="form-group">
                    <label>Time Slot</label>
                    <select name="time" required>
                        <option value="">-- Select Time --</option>
                        <option>09:00 AM</option><option>09:30 AM</option>
                        <option>10:00 AM</option><option>10:30 AM</option>
                        <option>11:00 AM</option><option>11:30 AM</option>
                        <option>12:00 PM</option><option>02:00 PM</option>
                        <option>02:30 PM</option><option>03:00 PM</option>
                        <option>03:30 PM</option><option>04:00 PM</option>
                        <option>04:30 PM</option><option>05:00 PM</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Reason for Visit</label>
                <textarea name="reason" rows="3" placeholder="Briefly describe your symptoms or reason..." required
                          style="resize:vertical;"></textarea>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Send OTP &amp; Book →</button>
        </form>
    </div>
</div>
</body>
</html>
