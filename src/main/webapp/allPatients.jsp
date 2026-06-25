<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.model.User, java.util.List" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }
    UserDAO dao = new UserDAO();
    int pageSize=8, currPage=1;
    try { currPage=Integer.parseInt(request.getParameter("page")); } catch(Exception e){}
    if(currPage<1) currPage=1;
    int total = dao.totalPatients();
    int totalPages=(int)Math.ceil((double)total/pageSize);
    if(currPage>totalPages&&totalPages>0) currPage=totalPages;
    List<User> patients = dao.getAllPatients((currPage-1)*pageSize, pageSize);
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>HMS — All Patients</title><%@ include file="theme.jsp" %></head>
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
    <a href="allPatients.jsp" class="active">👥&nbsp; All Patients</a><a href="allAppointments.jsp">📅&nbsp; All Appointments</a>
</div>
<div class="main">
    <div class="page-header"><h2>All Patients</h2><p>Total: <%= total %> registered patient<%= total!=1?"s":"" %>.</p></div>
    <div class="table-wrap">
        <table>
            <thead><tr><th>ID</th><th>Name</th><th>Age</th><th>Gender</th><th>Blood Group</th><th>Phone</th><th>Email</th></tr></thead>
            <tbody>
                <% if(patients.isEmpty()){ %><tr><td colspan="7" style="text-align:center;color:var(--text-dim);padding:24px;">No patients found.</td></tr>
                <% } else { for(User p:patients){ %>
                <tr>
                    <td><%= p.getId() %></td><td><strong><%= p.getName() %></strong></td>
                    <td><%= p.getAge() %></td><td><%= p.getGender() %></td>
                    <td><span class="badge badge-completed"><%= p.getBloodGroup() %></span></td>
                    <td><%= p.getPhone() %></td><td><%= p.getEmail() %></td>
                </tr>
                <%}}%>
            </tbody>
        </table>
    </div>
    <% if(totalPages>1){ %>
    <div class="pagination">
        <%= currPage>1?"<a href='allPatients.jsp?page="+(currPage-1)+"'>&laquo;</a>":"<span class='pg-disabled'>&laquo;</span>" %>
        <% for(int i=1;i<=totalPages;i++){ %><%= i==currPage?"<span class='pg-active'>"+i+"</span>":"<a href='allPatients.jsp?page="+i+"'>"+i+"</a>" %><% } %>
        <%= currPage<totalPages?"<a href='allPatients.jsp?page="+(currPage+1)+"'>&raquo;</a>":"<span class='pg-disabled'>&raquo;</span>" %>
    </div>
    <% } %>
</div>
</body>
</html>
