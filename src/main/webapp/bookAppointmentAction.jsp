<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmailService, com.model.User" %>
<%
    User patient = (User) session.getAttribute("loggedUser");
    if (patient==null||!"patient".equals(patient.getRole())) { response.sendRedirect("login.jsp"); return; }

    String doctorIdStr = request.getParameter("doctorId");
    String date        = request.getParameter("date");
    String time        = request.getParameter("time");
    String reason      = request.getParameter("reason");

    if (doctorIdStr==null||date==null||time==null||reason==null||reason.trim().isEmpty()) {
        session.setAttribute("errorMsg","All fields are required.");
        response.sendRedirect("bookAppointment.jsp"); return;
    }

    session.setAttribute("p_patientId", patient.getId());
    session.setAttribute("p_doctorId",  Integer.parseInt(doctorIdStr));
    session.setAttribute("p_date",      date);
    session.setAttribute("p_time",      time);
    session.setAttribute("p_reason",    reason.trim());
    session.setAttribute("pendingAction","BOOK APPOINTMENT");

    String otp = EmailService.sendOTP(patient.getEmail(), patient.getName(), "book an appointment");
    if (otp != null) {
        session.setAttribute("sessionOTP", otp);
        session.setAttribute("otpSentTo",  patient.getEmail());
        response.sendRedirect("verifyOTP.jsp");
    } else {
        session.setAttribute("errorMsg","Failed to send OTP. Try again.");
        response.sendRedirect("bookAppointment.jsp");
    }
%>
