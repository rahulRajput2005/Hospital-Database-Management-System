<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmailService, com.model.User" %>
<%
    User patient = (User) session.getAttribute("loggedUser");
    if (patient==null||!"patient".equals(patient.getRole())) { response.sendRedirect("login.jsp"); return; }

    int aId = Integer.parseInt(request.getParameter("appointmentId"));
    session.setAttribute("p_appointmentId", aId);
    session.setAttribute("pendingAction",   "CANCEL APPOINTMENT");

    String otp = EmailService.sendOTP(patient.getEmail(), patient.getName(), "cancel an appointment");
    if (otp != null) {
        session.setAttribute("sessionOTP", otp);
        session.setAttribute("otpSentTo",  patient.getEmail());
        response.sendRedirect("verifyOTP.jsp");
    } else {
        session.setAttribute("errorMsg","Failed to send OTP. Try again.");
        response.sendRedirect("patientDashboard.jsp");
    }
%>
