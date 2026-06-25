<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<% User patient=(User)session.getAttribute("loggedUser"); if(patient==null||!"patient".equals(patient.getRole())){response.sendRedirect("login.jsp");return;} %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — My Profile</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="patientDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Patient</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= patient.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">My Panel</div>
    <a href="patientDashboard.jsp">📅&nbsp; My Appointments</a>
    <a href="bookAppointment.jsp">➕&nbsp; Book Appointment</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">My Profile</div>
    <a href="patientProfile.jsp" class="active">👤&nbsp; View / Edit Profile</a>
</div>
<div class="main">
    <div class="page-header"><h2>My Profile</h2><p>Update your personal details. OTP verification required.</p></div>
    <div class="form-card">
        <h3>Edit Profile</h3>
        <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
            if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
            if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
        <form action="updatePatientAction.jsp" method="post">
            <div class="form-group">
                <label>ID (read-only)</label>
                <input type="text" value="<%= patient.getId() %>" readonly/>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group"><label>Full Name</label>
                    <input type="text" name="name" value="<%= patient.getName() %>" required/>
                </div>
                <div class="form-group"><label>Age</label>
                    <input type="number" name="age" value="<%= patient.getAge() %>" min="1" max="120" required/>
                </div>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group"><label>Gender</label>
                    <select name="gender" required>
                        <option <%= "Male".equals(patient.getGender())?"selected":"" %>>Male</option>
                        <option <%= "Female".equals(patient.getGender())?"selected":"" %>>Female</option>
                        <option <%= "Other".equals(patient.getGender())?"selected":"" %>>Other</option>
                    </select>
                </div>
                <div class="form-group"><label>Blood Group</label>
                    <select name="bloodGroup" required>
                        <% String[] bgs={"A+","A-","B+","B-","AB+","AB-","O+","O-"};
                        for(String b:bgs){%><option <%=b.equals(patient.getBloodGroup())?"selected":""%>><%=b%></option><%}%>
                    </select>
                </div>
            </div>
            <div class="form-group"><label>Phone</label>
                <input type="text" name="phone" value="<%= patient.getPhone() %>" required/>
            </div>
            <div class="form-group"><label>Email</label>
                <input type="email" name="email" value="<%= patient.getEmail() %>" required/>
            </div>
            <div class="form-group"><label>New Password</label>
                <input type="password" name="password" placeholder="Enter new password" required/>
            </div>
            <div class="alert alert-info" style="font-size:0.83rem;margin-bottom:14px;">
                📧 An OTP will be sent to your current email: <strong><%= patient.getEmail() %></strong>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Send OTP &amp; Save →</button>
        </form>
    </div>
</div>
</body>
</html>
