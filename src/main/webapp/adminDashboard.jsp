<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.dao.AppointmentDAO, com.model.User, java.util.List" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin == null || !"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }

    UserDAO uDao = new UserDAO();
    AppointmentDAO aDao = new AppointmentDAO();

    int totalDoctors      = uDao.totalDoctors();
    int totalPatients     = uDao.totalPatients();
    int totalAppointments = aDao.totalAppointments();
    int scheduled         = aDao.countByStatus("Scheduled");
    int completed         = aDao.countByStatus("Completed");
    int cancelled         = aDao.countByStatus("Cancelled");

    int pageSize = 8;
    int currPage = 1;
    try { currPage = Integer.parseInt(request.getParameter("page")); } catch(Exception e){}
    if (currPage < 1) currPage = 1;
    int totalPages = (int) Math.ceil((double) totalDoctors / pageSize);
    if (currPage > totalPages && totalPages > 0) currPage = totalPages;
    int offset = (currPage - 1) * pageSize;
    List<User> doctors = uDao.getAllDoctors(offset, pageSize);
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><title>HMS — Admin Dashboard</title>
<%@ include file="theme.jsp" %>
</head>
<body>

<div class="navbar">
    <a class="navbar-brand" href="adminDashboard.jsp">🏥 &nbsp;<span>HMS</span>&nbsp; Admin</a>
    <div class="navbar-right">
        <span class="navbar-user">👤 <%= admin.getName() %></span>
        <a href="logout.jsp" class="btn-logout">Logout</a>
    </div>
</div>

<div class="sidebar">
    <div class="sidebar-section">Overview</div>
    <a href="adminDashboard.jsp" class="active">🏠&nbsp; Dashboard</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Doctors</div>
    <a href="addDoctor.jsp">➕&nbsp; Add Doctor</a>
    <a href="updateDoctor.jsp">✏️&nbsp; Update Doctor</a>
    <a href="deleteDoctor.jsp">🗑️&nbsp; Delete Doctor</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Records</div>
    <a href="allPatients.jsp">👥&nbsp; All Patients</a>
    <a href="allAppointments.jsp">📅&nbsp; All Appointments</a>
</div>

<div class="main">
    <div class="page-header">
        <h2>Admin Dashboard</h2>
        <p>Welcome back, <%= admin.getName() %>! Here's today's overview.</p>
    </div>

    <%
        String suc = (String) session.getAttribute("successMsg");
        String err = (String) session.getAttribute("errorMsg");
        if (suc != null) { session.removeAttribute("successMsg"); %><div class="alert alert-success"><%= suc %></div><% }
        if (err != null) { session.removeAttribute("errorMsg");   %><div class="alert alert-error"><%= err %></div>  <% } %>

    <!-- Stat Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon">🩺</div>
            <div><div class="stat-val"><%= totalDoctors %></div><div class="stat-lbl">Total Doctors</div></div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">👥</div>
            <div><div class="stat-val"><%= totalPatients %></div><div class="stat-lbl">Total Patients</div></div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">📅</div>
            <div><div class="stat-val"><%= totalAppointments %></div><div class="stat-lbl">Total Appointments</div></div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🟡</div>
            <div><div class="stat-val"><%= scheduled %></div><div class="stat-lbl">Scheduled</div></div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🟢</div>
            <div><div class="stat-val"><%= completed %></div><div class="stat-lbl">Completed</div></div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🔴</div>
            <div><div class="stat-val"><%= cancelled %></div><div class="stat-lbl">Cancelled</div></div>
        </div>
    </div>

    <!-- Doctors Table -->
    <div class="page-header" style="display:flex;justify-content:space-between;align-items:center;">
        <h2 style="font-size:1.1rem;">Doctor Directory</h2>
        <a href="addDoctor.jsp" class="btn btn-primary btn-sm">+ Add Doctor</a>
    </div>
    <div class="table-wrap">
        <table>
            <thead><tr>
                <th>ID</th><th>Name</th><th>Specialization</th><th>Age</th><th>Gender</th><th>Phone</th><th>Email</th>
            </tr></thead>
            <tbody>
                <% if (doctors.isEmpty()) { %>
                    <tr><td colspan="7" style="text-align:center;color:var(--text-dim);padding:24px;">No doctors found.</td></tr>
                <% } else { for (User d : doctors) { %>
                    <tr>
                        <td><%= d.getId() %></td>
                        <td><strong><%= d.getName() %></strong></td>
                        <td><span class="badge badge-scheduled"><%= d.getSpecialization() %></span></td>
                        <td><%= d.getAge() %></td>
                        <td><%= d.getGender() %></td>
                        <td><%= d.getPhone() %></td>
                        <td><%= d.getEmail() %></td>
                    </tr>
                <% } } %>
            </tbody>
        </table>
    </div>
    <% if (totalPages > 1) { %>
    <div class="pagination">
        <%= currPage > 1 ? "<a href='adminDashboard.jsp?page="+(currPage-1)+"'>&laquo;</a>" : "<span class='pg-disabled'>&laquo;</span>" %>
        <% for (int i=1; i<=totalPages; i++) { %>
            <%= i==currPage ? "<span class='pg-active'>"+i+"</span>" : "<a href='adminDashboard.jsp?page="+i+"'>"+i+"</a>" %>
        <% } %>
        <%= currPage < totalPages ? "<a href='adminDashboard.jsp?page="+(currPage+1)+"'>&raquo;</a>" : "<span class='pg-disabled'>&raquo;</span>" %>
    </div>
    <% } %>
</div>
</body>
</html>
