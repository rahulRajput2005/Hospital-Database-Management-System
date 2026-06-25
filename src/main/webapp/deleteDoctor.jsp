<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.model.User" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }
    UserDAO dao = new UserDAO();
    User doc = null;
    String sid = request.getParameter("searchId");
    if (sid!=null&&!sid.isEmpty()) {
        try { doc = dao.getUserById(Integer.parseInt(sid)); if (doc!=null&&!"doctor".equals(doc.getRole())) doc=null; } catch(Exception e){}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — Delete Doctor</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="adminDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Admin</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= admin.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">Overview</div><a href="adminDashboard.jsp">🏠&nbsp; Dashboard</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Doctors</div>
    <a href="addDoctor.jsp">➕&nbsp; Add Doctor</a>
    <a href="updateDoctor.jsp">✏️&nbsp; Update Doctor</a>
    <a href="deleteDoctor.jsp" class="active">🗑️&nbsp; Delete Doctor</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Records</div>
    <a href="allPatients.jsp">👥&nbsp; All Patients</a><a href="allAppointments.jsp">📅&nbsp; All Appointments</a>
</div>
<div class="main">
    <div class="page-header"><h2>Delete Doctor</h2><p>Search and permanently remove a doctor from the system.</p></div>
    <div class="form-card" style="max-width:520px;">
        <h3>Find Doctor</h3>
        <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
            if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
            if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
        <form method="get" action="deleteDoctor.jsp">
            <div class="search-row">
                <input type="number" name="searchId" placeholder="Enter Doctor ID" value="<%= sid!=null?sid:"" %>" required/>
                <button type="submit" class="btn btn-primary">Search</button>
            </div>
        </form>
        <% if (sid!=null&&!sid.isEmpty()) {
            if (doc!=null) { %>
            <table class="info-table">
                <tr><td class="info-label">ID</td><td class="info-value"><%= doc.getId() %></td></tr>
                <tr><td class="info-label">Name</td><td class="info-value"><%= doc.getName() %></td></tr>
                <tr><td class="info-label">Specialization</td><td class="info-value"><%= doc.getSpecialization() %></td></tr>
                <tr><td class="info-label">Age</td><td class="info-value"><%= doc.getAge() %></td></tr>
                <tr><td class="info-label">Email</td><td class="info-value"><%= doc.getEmail() %></td></tr>
            </table>
            <form action="deleteDoctorAction.jsp" method="post" style="margin-top:20px;"
                  onsubmit="return confirm('Delete Dr. <%= doc.getName() %>? This also deletes all their appointments.');">
                <input type="hidden" name="id" value="<%= doc.getId() %>"/>
                <button type="submit" class="btn btn-danger btn-block">🗑️ Delete Doctor</button>
            </form>
        <% } else { %><div class="alert alert-error">No doctor found with ID <%= sid %>.</div><% } } %>
    </div>
</div>
</body>
</html>
