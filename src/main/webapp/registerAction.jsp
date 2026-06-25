<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.dao.EmailService, com.model.User" %>
<%
    String name    = request.getParameter("name");
    String ageStr  = request.getParameter("age");
    String gender  = request.getParameter("gender");
    String bg      = request.getParameter("bloodGroup");
    String phone   = request.getParameter("phone");
    String email   = request.getParameter("email");
    String pass    = request.getParameter("password");
    String confirm = request.getParameter("confirmPassword");

    // Validate
    if (name==null||name.trim().isEmpty()||email==null||email.trim().isEmpty()||pass==null||pass.isEmpty()) {
        session.setAttribute("registerError", "All fields are required.");
        response.sendRedirect("register.jsp"); return;
    }
    if (!pass.equals(confirm)) {
        session.setAttribute("registerError", "Passwords do not match.");
        response.sendRedirect("register.jsp"); return;
    }
    int age = 0;
    try { age = Integer.parseInt(ageStr.trim()); if (age<1||age>120) throw new Exception(); }
    catch (Exception e) { session.setAttribute("registerError","Enter a valid age."); response.sendRedirect("register.jsp"); return; }

    // Duplicate email check
    UserDAO dao = new UserDAO();
    if (dao.getUserByEmail(email.trim()) != null) {
        session.setAttribute("registerError", "This email is already registered. Please login.");
        response.sendRedirect("register.jsp"); return;
    }

    // Send OTP
    String otp = EmailService.sendOTP(email.trim(), name.trim(), "register as a patient");
    if (otp == null) {
        session.setAttribute("registerError", "Failed to send OTP. Check your email and try again.");
        response.sendRedirect("register.jsp"); return;
    }

    // Store pending data
    session.setAttribute("pendingAction",  "REGISTER");
    session.setAttribute("sessionOTP",     otp);
    session.setAttribute("otpSentTo",      email.trim());
    session.setAttribute("p_name",         name.trim());
    session.setAttribute("p_age",          age);
    session.setAttribute("p_gender",       gender);
    session.setAttribute("p_phone",        phone.trim());
    session.setAttribute("p_email",        email.trim());
    session.setAttribute("p_password",     pass);
    session.setAttribute("p_bloodGroup",   bg);

    response.sendRedirect("verifyOTP.jsp");
%>
