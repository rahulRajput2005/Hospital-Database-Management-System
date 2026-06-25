<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.AppointmentDAO, com.model.User, com.model.Appointment, java.util.List" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }
    AppointmentDAO dao = new AppointmentDAO();
    int pageSize=10, currPage=1;
    try { currPage=Integer.parseInt(request.getParameter("page")); } catch(Exception e){}
    if(currPage<1) currPage=1;
    int total=dao.totalAppointments();
    int totalPages=(int)Math.ceil((double)total/pageSize);
    if(currPage>totalPages&&totalPages>0) currPage=totalPages;
    List<Appointment> list = dao.getAllAppointments((currPage-1)*pageSize, pageSize);
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — All Appointments</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="adminDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Admin</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= admin.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">Overview</div><a href="adminDashboard.jsp">🏠&nbsp; Dashboard</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Doctors</div>
    <a href="addDoctor.jsp">➕&nbsp; Add Doctor</a><a href="updateDoctor.jsp">✏️&nbsp; Update Doctor</a><a href="deleteDoctor.jsp">🗑️&nbsp; Delete Doctor</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Records</div>
    <a href="allPatients.jsp">👥&nbsp; All Patients</a><a href="allAppointments.jsp" class="active">📅&nbsp; All Appointments</a>
</div>
<div class="main">
    <div class="page-header"><h2>All Appointments</h2><p>Total: <%= total %> appointment<%= total!=1?"s":"" %> in the system.</p></div>
    <div class="table-wrap">
        <table>
            <thead><tr><th>ID</th><th>Patient</th><th>Doctor</th><th>Specialization</th><th>Date</th><th>Time</th><th>Reason</th><th>Status</th></tr></thead>
            <tbody>
                <% if(list.isEmpty()){ %><tr><td colspan="8" style="text-align:center;color:var(--text-dim);padding:24px;">No appointments found.</td></tr>
                <% } else { for(Appointment a:list) {
                    String badge="badge-scheduled";
                    if("Completed".equals(a.getStatus()))  badge="badge-completed";
                    if("Cancelled".equals(a.getStatus()))  badge="badge-cancelled"; %>
                <tr>
                    <td><%= a.getId() %></td>
                    <td><%= a.getPatientName() %></td>
                    <td><strong><%= a.getDoctorName() %></strong></td>
                    <td><%= a.getDoctorSpecialization() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><%= a.getReason() %></td>
                    <td><span class="badge <%= badge %>"><%= a.getStatus() %></span></td>
                </tr>
                <%}}%>
            </tbody>
        </table>
    </div>
    <% if(totalPages>1){ %>
    <div class="pagination">
        <%= currPage>1?"<a href='allAppointments.jsp?page="+(currPage-1)+"'>&laquo;</a>":"<span class='pg-disabled'>&laquo;</span>" %>
        <% for(int i=1;i<=totalPages;i++){ %><%= i==currPage?"<span class='pg-active'>"+i+"</span>":"<a href='allAppointments.jsp?page="+i+"'>"+i+"</a>" %><% } %>
        <%= currPage<totalPages?"<a href='allAppointments.jsp?page="+(currPage+1)+"'>&raquo;</a>":"<span class='pg-disabled'>&raquo;</span>" %>
    </div>
    <% } %>
</div>
</body>
</html>
