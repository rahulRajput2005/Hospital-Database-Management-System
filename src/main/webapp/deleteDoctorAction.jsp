<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.dao.EmailService, com.model.User" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }
    int id = Integer.parseInt(request.getParameter("id"));
    User doc = new UserDAO().getUserById(id);
    if (doc==null) { session.setAttribute("errorMsg","Doctor not found."); response.sendRedirect("deleteDoctor.jsp"); return; }
    session.setAttribute("p_id",          id);
    session.setAttribute("pendingAction", "DELETE DOCTOR");
    String otp = EmailService.sendOTP(doc.getEmail(), doc.getName(), "confirm deletion of their account");
    if (otp!=null) {
        session.setAttribute("sessionOTP", otp);
        session.setAttribute("otpSentTo",  doc.getEmail());
        response.sendRedirect("verifyOTP.jsp");
    } else {
        session.setAttribute("errorMsg","Failed to send OTP."); response.sendRedirect("deleteDoctor.jsp");
    }
%>
