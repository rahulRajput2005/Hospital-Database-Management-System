<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.AppointmentDAO, com.model.User" %>
<%
    User doctor = (User) session.getAttribute("loggedUser");
    if (doctor==null||!"doctor".equals(doctor.getRole())) { response.sendRedirect("login.jsp"); return; }
    int aId = Integer.parseInt(request.getParameter("appointmentId"));
    String status = request.getParameter("status");
    AppointmentDAO dao = new AppointmentDAO();
    boolean ok = dao.updateStatus(aId, doctor.getId(), status);
    session.setAttribute(ok?"successMsg":"errorMsg", ok?"Appointment marked as "+status+".":"Status update failed.");
    response.sendRedirect("doctorDashboard.jsp");
%>
