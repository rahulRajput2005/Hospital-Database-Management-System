<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.AppointmentDAO, com.model.User, com.model.Appointment, java.util.List" %>
<%
    User patient = (User) session.getAttribute("loggedUser");
    if (patient==null||!"patient".equals(patient.getRole())) { response.sendRedirect("login.jsp"); return; }
    AppointmentDAO dao = new AppointmentDAO();
    int pageSize=8, currPage=1;
    try { currPage=Integer.parseInt(request.getParameter("page")); } catch(Exception e){}
    if(currPage<1) currPage=1;
    int total=dao.countByPatient(patient.getId());
    int totalPages=(int)Math.ceil((double)total/pageSize);
    if(currPage>totalPages&&totalPages>0) currPage=totalPages;
    List<Appointment> list = dao.getByPatient(patient.getId(),(currPage-1)*pageSize,pageSize);
    int scheduled=0, completed=0;
    for(Appointment a:list){ if("Scheduled".equals(a.getStatus()))scheduled++; if("Completed".equals(a.getStatus()))completed++; }
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — Patient Dashboard</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="patientDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Patient</a>
    <div class="navbar-right"><span class="navbar-user">👤 <%= patient.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">My Panel</div>
    <a href="patientDashboard.jsp" class="active">📅&nbsp; My Appointments</a>
    <a href="bookAppointment.jsp">➕&nbsp; Book Appointment</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">My Profile</div>
    <a href="patientProfile.jsp">👤&nbsp; View / Edit Profile</a>
</div>
<div class="main">
    <div class="page-header">
        <h2>Welcome, <%= patient.getName() %></h2>
        <p>Blood Group: <strong style="color:var(--purple)"><%= patient.getBloodGroup() %></strong> &nbsp;|&nbsp; <%= total %> total appointment<%= total!=1?"s":"" %></p>
    </div>
    <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
        if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
        if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>

    <div class="stats-grid" style="grid-template-columns:repeat(3,1fr);max-width:540px;margin-bottom:26px;">
        <div class="stat-card"><div class="stat-icon">📅</div><div><div class="stat-val"><%= total %></div><div class="stat-lbl">Total</div></div></div>
        <div class="stat-card"><div class="stat-icon">🟡</div><div><div class="stat-val"><%= scheduled %></div><div class="stat-lbl">Scheduled</div></div></div>
        <div class="stat-card"><div class="stat-icon">🟢</div><div><div class="stat-val"><%= completed %></div><div class="stat-lbl">Completed</div></div></div>
    </div>

    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:16px;">
        <h2 style="font-size:1.1rem;">My Appointments</h2>
        <a href="bookAppointment.jsp" class="btn btn-primary btn-sm">+ Book Appointment</a>
    </div>
    <div class="table-wrap">
        <table>
            <thead><tr><th>ID</th><th>Doctor</th><th>Specialization</th><th>Date</th><th>Time</th><th>Reason</th><th>Status</th><th>Action</th></tr></thead>
            <tbody>
                <% if(list.isEmpty()){ %><tr><td colspan="8" style="text-align:center;color:var(--text-dim);padding:24px;">No appointments yet. <a href="bookAppointment.jsp" style="color:var(--purple)">Book one now!</a></td></tr>
                <% } else { for(Appointment a:list) {
                    String badge="badge-scheduled";
                    if("Completed".equals(a.getStatus())) badge="badge-completed";
                    if("Cancelled".equals(a.getStatus())) badge="badge-cancelled"; %>
                <tr>
                    <td><%= a.getId() %></td>
                    <td><strong>Dr. <%= a.getDoctorName() %></strong></td>
                    <td><%= a.getDoctorSpecialization() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><%= a.getReason() %></td>
                    <td><span class="badge <%=badge%>"><%= a.getStatus() %></span></td>
                    <td>
                        <% if("Scheduled".equals(a.getStatus())) { %>
                        <form action="cancelAppointmentAction.jsp" method="post"
                              onsubmit="return confirm('Cancel this appointment with Dr. <%=a.getDoctorName()%>?');">
                            <input type="hidden" name="appointmentId" value="<%= a.getId() %>"/>
                            <button type="submit" class="btn btn-danger btn-sm">✕ Cancel</button>
                        </form>
                        <% } else { %><span style="color:var(--text-dim);font-size:0.82rem;">—</span><% } %>
                    </td>
                </tr>
                <%}}%>
            </tbody>
        </table>
    </div>
    <% if(totalPages>1){ %>
    <div class="pagination">
        <%= currPage>1?"<a href='patientDashboard.jsp?page="+(currPage-1)+"'>&laquo;</a>":"<span class='pg-disabled'>&laquo;</span>" %>
        <% for(int i=1;i<=totalPages;i++){ %><%= i==currPage?"<span class='pg-active'>"+i+"</span>":"<a href='patientDashboard.jsp?page="+i+"'>"+i+"</a>" %><% } %>
        <%= currPage<totalPages?"<a href='patientDashboard.jsp?page="+(currPage+1)+"'>&raquo;</a>":"<span class='pg-disabled'>&raquo;</span>" %>
    </div>
    <% } %>
</div>
</body>
</html>
