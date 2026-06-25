<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.AppointmentDAO, com.model.User, com.model.Appointment, java.util.List" %>
<%
    User doctor = (User) session.getAttribute("loggedUser");
    if (doctor==null||!"doctor".equals(doctor.getRole())) { response.sendRedirect("login.jsp"); return; }
    AppointmentDAO dao = new AppointmentDAO();
    int pageSize=8, currPage=1;
    try { currPage=Integer.parseInt(request.getParameter("page")); } catch(Exception e){}
    if(currPage<1) currPage=1;
    int total=dao.countByDoctor(doctor.getId());
    int scheduled=dao.countByStatus("Scheduled"), completed=dao.countByStatus("Completed");
    int totalPages=(int)Math.ceil((double)total/pageSize);
    if(currPage>totalPages&&totalPages>0) currPage=totalPages;
    List<Appointment> list = dao.getByDoctor(doctor.getId(),(currPage-1)*pageSize,pageSize);
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — Doctor Dashboard</title><%@ include file="theme.jsp" %></head>
<body>
<div class="navbar">
    <a class="navbar-brand" href="doctorDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Doctor</a>
    <div class="navbar-right"><span class="navbar-user">🩺 Dr. <%= doctor.getName() %></span><a href="logout.jsp" class="btn-logout">Logout</a></div>
</div>
<div class="sidebar">
    <div class="sidebar-section">My Panel</div>
    <a href="doctorDashboard.jsp" class="active">📅&nbsp; My Appointments</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">My Profile</div>
    <a href="doctorProfile.jsp">👤&nbsp; View Profile</a>
</div>
<div class="main">
    <div class="page-header">
        <h2>Welcome, Dr. <%= doctor.getName() %></h2>
        <p><%= doctor.getSpecialization() %> — <%= total %> total appointment<%= total!=1?"s":"" %></p>
    </div>
    <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
        if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
        if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
    <div class="stats-grid" style="grid-template-columns:repeat(3,1fr);max-width:600px;margin-bottom:28px;">
        <div class="stat-card"><div class="stat-icon">📅</div><div><div class="stat-val"><%= total %></div><div class="stat-lbl">Total</div></div></div>
        <div class="stat-card"><div class="stat-icon">🟡</div><div><div class="stat-val"><%= scheduled %></div><div class="stat-lbl">Scheduled</div></div></div>
        <div class="stat-card"><div class="stat-icon">🟢</div><div><div class="stat-val"><%= completed %></div><div class="stat-lbl">Completed</div></div></div>
    </div>
    <div class="table-wrap">
        <table>
            <thead><tr><th>ID</th><th>Patient</th><th>Date</th><th>Time</th><th>Reason</th><th>Status</th><th>Action</th></tr></thead>
            <tbody>
                <% if(list.isEmpty()){ %><tr><td colspan="7" style="text-align:center;color:var(--text-dim);padding:24px;">No appointments yet.</td></tr>
                <% } else { for(Appointment a:list) {
                    String badge="badge-scheduled";
                    if("Completed".equals(a.getStatus())) badge="badge-completed";
                    if("Cancelled".equals(a.getStatus())) badge="badge-cancelled"; %>
                <tr>
                    <td><%= a.getId() %></td>
                    <td><strong><%= a.getPatientName() %></strong></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><%= a.getReason() %></td>
                    <td><span class="badge <%=badge%>"><%= a.getStatus() %></span></td>
                    <td>
                        <% if("Scheduled".equals(a.getStatus())) { %>
                        <form action="updateAppointmentStatus.jsp" method="post" style="display:inline;">
                            <input type="hidden" name="appointmentId" value="<%= a.getId() %>"/>
                            <input type="hidden" name="status" value="Completed"/>
                            <button type="submit" class="btn btn-success btn-sm">✓ Done</button>
                        </form>
                        <form action="updateAppointmentStatus.jsp" method="post" style="display:inline;margin-left:4px;">
                            <input type="hidden" name="appointmentId" value="<%= a.getId() %>"/>
                            <input type="hidden" name="status" value="Cancelled"/>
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
        <%= currPage>1?"<a href='doctorDashboard.jsp?page="+(currPage-1)+"'>&laquo;</a>":"<span class='pg-disabled'>&laquo;</span>" %>
        <% for(int i=1;i<=totalPages;i++){ %><%= i==currPage?"<span class='pg-active'>"+i+"</span>":"<a href='doctorDashboard.jsp?page="+i+"'>"+i+"</a>" %><% } %>
        <%= currPage<totalPages?"<a href='doctorDashboard.jsp?page="+(currPage+1)+"'>&raquo;</a>":"<span class='pg-disabled'>&raquo;</span>" %>
    </div>
    <% } %>
</div>
</body>
</html>
