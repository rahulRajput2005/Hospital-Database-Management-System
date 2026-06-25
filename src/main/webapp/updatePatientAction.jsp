<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmailService, com.model.User" %>
<%
    User patient = (User) session.getAttribute("loggedUser");
    if (patient==null||!"patient".equals(patient.getRole())) { response.sendRedirect("login.jsp"); return; }

    session.setAttribute("p_name",      request.getParameter("name").trim());
    session.setAttribute("p_age",       Integer.parseInt(request.getParameter("age")));
    session.setAttribute("p_gender",    request.getParameter("gender"));
    session.setAttribute("p_phone",     request.getParameter("phone").trim());
    session.setAttribute("p_email",     request.getParameter("email").trim());
    session.setAttribute("p_password",  request.getParameter("password"));
    session.setAttribute("p_bloodGroup",request.getParameter("bloodGroup"));
    session.setAttribute("pendingAction","UPDATE PROFILE");

    // OTP sent to current email (not the new one being set)
    String otp = EmailService.sendOTP(patient.getEmail(), patient.getName(), "update your profile");
    if (otp != null) {
        session.setAttribute("sessionOTP", otp);
        session.setAttribute("otpSentTo",  patient.getEmail());
        response.sendRedirect("verifyOTP.jsp");
    } else {
        session.setAttribute("errorMsg","Failed to send OTP. Try again.");
        response.sendRedirect("patientProfile.jsp");
    }
%>
