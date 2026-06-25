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
<head><meta charset="UTF-8"><title>HMS — Update Doctor</title><%@ include file="theme.jsp" %></head>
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
    <a href="updateDoctor.jsp" class="active">✏️&nbsp; Update Doctor</a>
    <a href="deleteDoctor.jsp">🗑️&nbsp; Delete Doctor</a>
    <div class="sidebar-divider"></div>
    <div class="sidebar-section">Records</div>
    <a href="allPatients.jsp">👥&nbsp; All Patients</a><a href="allAppointments.jsp">📅&nbsp; All Appointments</a>
</div>
<div class="main">
    <div class="page-header"><h2>Update Doctor</h2><p>Search by ID, then edit and save.</p></div>
    <div class="form-card" style="max-width:560px;">
        <h3>Find Doctor</h3>
        <%  String suc=(String)session.getAttribute("successMsg"); String err=(String)session.getAttribute("errorMsg");
            if(suc!=null){session.removeAttribute("successMsg");%><div class="alert alert-success"><%=suc%></div><%}
            if(err!=null){session.removeAttribute("errorMsg");%><div class="alert alert-error"><%=err%></div><%}%>
        <form method="get" action="updateDoctor.jsp">
            <div class="search-row">
                <input type="number" name="searchId" placeholder="Enter Doctor ID" value="<%= sid!=null?sid:"" %>" required/>
                <button type="submit" class="btn btn-primary">Search</button>
            </div>
        </form>
        <% if (sid!=null&&!sid.isEmpty()) {
            if (doc!=null) { %>
        <form action="updateDoctorAction.jsp" method="post">
            <input type="hidden" name="id" value="<%= doc.getId() %>"/>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group"><label>Full Name</label><input type="text" name="name" value="<%= doc.getName() %>" required/></div>
                <div class="form-group"><label>Age</label><input type="number" name="age" value="<%= doc.getAge() %>" required/></div>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                <div class="form-group"><label>Gender</label>
                    <select name="gender" required>
                        <option <%= "Male".equals(doc.getGender())?"selected":"" %>>Male</option>
                        <option <%= "Female".equals(doc.getGender())?"selected":"" %>>Female</option>
                        <option <%= "Other".equals(doc.getGender())?"selected":"" %>>Other</option>
                    </select>
                </div>
                <div class="form-group"><label>Specialization</label>
                    <select name="specialization" required>
                        <% String[] specs={"Cardiologist","Neurologist","Orthopedic","Dermatologist","Pediatrician","Psychiatrist","Gynecologist","General Physician","ENT Specialist","Ophthalmologist","Dentist","Radiologist"};
                        for(String sp:specs){%>
                            <option <%=sp.equals(doc.getSpecialization())?"selected":""%>><%=sp%></option>
                        <%}%>
                    </select>
                </div>
            </div>
            <div class="form-group"><label>Phone</label><input type="text" name="phone" value="<%= doc.getPhone() %>" required/></div>
            <div class="form-group"><label>Email</label><input type="email" name="email" value="<%= doc.getEmail() %>" required/></div>
            <div class="form-group"><label>New Password</label><input type="password" name="password" placeholder="Enter new password" required/></div>
            <button type="submit" class="btn btn-primary btn-block">Send OTP & Update →</button>
        </form>
        <% } else { %><div class="alert alert-error">No doctor found with ID <%= sid %>.</div><% } } %>
    </div>
</div>
</body>
</html>
