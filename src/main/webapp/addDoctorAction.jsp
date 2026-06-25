<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmailService, com.model.User" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if (admin==null||!"admin".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }

    String email = request.getParameter("email");
    String name  = request.getParameter("name");
    session.setAttribute("p_name",           name);
    session.setAttribute("p_age",            Integer.parseInt(request.getParameter("age")));
    session.setAttribute("p_gender",         request.getParameter("gender"));
    session.setAttribute("p_phone",          request.getParameter("phone"));
    session.setAttribute("p_email",          email);
    session.setAttribute("p_password",       request.getParameter("password"));
    session.setAttribute("p_specialization", request.getParameter("specialization"));
    session.setAttribute("pendingAction",    "ADD DOCTOR");

    String otp = EmailService.sendOTP(email, name, "add a doctor account");
    if (otp != null) {
        session.setAttribute("sessionOTP", otp);
        session.setAttribute("otpSentTo",  email);
        response.sendRedirect("verifyOTP.jsp");
    } else {
        session.setAttribute("errorMsg", "Failed to send OTP. Check the email address.");
        response.sendRedirect("addDoctor.jsp");
    }
%>
