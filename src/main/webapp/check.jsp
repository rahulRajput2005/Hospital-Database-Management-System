<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.model.User" %>
<%
    String email    = request.getParameter("email");
    String password = request.getParameter("password");
    UserDAO dao = new UserDAO();
    User u = dao.login(email, password);
    if (u != null) {
        session.setAttribute("loggedUser", u);
        if ("admin".equals(u.getRole()))        response.sendRedirect("adminDashboard.jsp");
        else if ("doctor".equals(u.getRole()))  response.sendRedirect("doctorDashboard.jsp");
        else                                    response.sendRedirect("patientDashboard.jsp");
    } else {
        session.setAttribute("loginError", "Invalid email or password.");
        response.sendRedirect("login.jsp");
    }
%>
