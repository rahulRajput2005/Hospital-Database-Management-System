<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.UserDAO, com.dao.AppointmentDAO, com.model.User, com.model.Appointment" %>
<%
    String entered    = request.getParameter("otp");
    String sessionOTP = (String) session.getAttribute("sessionOTP");
    String action     = (String) session.getAttribute("pendingAction");

    if (entered == null || !entered.trim().equalsIgnoreCase(sessionOTP)) {
        session.setAttribute("otpError", "Incorrect OTP. Please try again.");
        response.sendRedirect("verifyOTP.jsp"); return;
    }
    session.removeAttribute("sessionOTP");
    session.removeAttribute("otpSentTo");

    UserDAO uDao = new UserDAO();
    AppointmentDAO aDao = new AppointmentDAO();

    // ── REGISTER ─────────────────────────────────────────────────────────────
    if ("REGISTER".equals(action)) {
        User u = new User();
        u.setName((String) session.getAttribute("p_name"));
        u.setAge((int) session.getAttribute("p_age"));
        u.setGender((String) session.getAttribute("p_gender"));
        u.setPhone((String) session.getAttribute("p_phone"));
        u.setEmail((String) session.getAttribute("p_email"));
        u.setPassword((String) session.getAttribute("p_password"));
        u.setBloodGroup((String) session.getAttribute("p_bloodGroup"));
        boolean ok = uDao.registerPatient(u);
        session.removeAttribute("p_name"); session.removeAttribute("p_age");
        session.removeAttribute("p_gender"); session.removeAttribute("p_phone");
        session.removeAttribute("p_email"); session.removeAttribute("p_password");
        session.removeAttribute("p_bloodGroup"); session.removeAttribute("pendingAction");
        session.setAttribute(ok ? "regSuccess" : "loginError",
            ok ? "Registration successful! Please login." : "Registration failed. Try again.");
        response.sendRedirect("login.jsp");

    // ── ADD DOCTOR ───────────────────────────────────────────────────────────
    } else if ("ADD DOCTOR".equals(action)) {
        User u = new User();
        u.setName((String) session.getAttribute("p_name"));
        u.setAge((int) session.getAttribute("p_age"));
        u.setGender((String) session.getAttribute("p_gender"));
        u.setPhone((String) session.getAttribute("p_phone"));
        u.setEmail((String) session.getAttribute("p_email"));
        u.setPassword((String) session.getAttribute("p_password"));
        u.setSpecialization((String) session.getAttribute("p_specialization"));
        boolean ok = uDao.addDoctor(u);
        for (String k : new String[]{"p_name","p_age","p_gender","p_phone","p_email","p_password","p_specialization","pendingAction"})
            session.removeAttribute(k);
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Doctor added successfully!" : "Failed to add doctor.");
        response.sendRedirect("addDoctor.jsp");

    // ── UPDATE DOCTOR ────────────────────────────────────────────────────────
    } else if ("UPDATE DOCTOR".equals(action)) {
        User u = new User();
        u.setId((int) session.getAttribute("p_id"));
        u.setName((String) session.getAttribute("p_name"));
        u.setAge((int) session.getAttribute("p_age"));
        u.setGender((String) session.getAttribute("p_gender"));
        u.setPhone((String) session.getAttribute("p_phone"));
        u.setEmail((String) session.getAttribute("p_email"));
        u.setPassword((String) session.getAttribute("p_password"));
        u.setSpecialization((String) session.getAttribute("p_specialization"));
        boolean ok = uDao.updateDoctor(u);
        for (String k : new String[]{"p_id","p_name","p_age","p_gender","p_phone","p_email","p_password","p_specialization","pendingAction"})
            session.removeAttribute(k);
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Doctor updated successfully!" : "Update failed.");
        response.sendRedirect("updateDoctor.jsp");

    // ── DELETE DOCTOR ────────────────────────────────────────────────────────
    } else if ("DELETE DOCTOR".equals(action)) {
        int id = (int) session.getAttribute("p_id");
        boolean ok = uDao.deleteDoctor(id);
        session.removeAttribute("p_id"); session.removeAttribute("pendingAction");
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Doctor deleted." : "Delete failed.");
        response.sendRedirect("deleteDoctor.jsp");

    // ── BOOK APPOINTMENT ─────────────────────────────────────────────────────
    } else if ("BOOK APPOINTMENT".equals(action)) {
        Appointment a = new Appointment();
        a.setPatientId((int) session.getAttribute("p_patientId"));
        a.setDoctorId((int) session.getAttribute("p_doctorId"));
        a.setAppointmentDate((String) session.getAttribute("p_date"));
        a.setAppointmentTime((String) session.getAttribute("p_time"));
        a.setReason((String) session.getAttribute("p_reason"));
        boolean ok = aDao.bookAppointment(a);
        for (String k : new String[]{"p_patientId","p_doctorId","p_date","p_time","p_reason","pendingAction"})
            session.removeAttribute(k);
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Appointment booked!" : "Booking failed.");
        response.sendRedirect("patientDashboard.jsp");

    // ── CANCEL APPOINTMENT ───────────────────────────────────────────────────
    } else if ("CANCEL APPOINTMENT".equals(action)) {
        User patient = (User) session.getAttribute("loggedUser");
        int aId = (int) session.getAttribute("p_appointmentId");
        boolean ok = aDao.cancelAppointment(aId, patient.getId());
        session.removeAttribute("p_appointmentId"); session.removeAttribute("pendingAction");
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Appointment cancelled." : "Cancel failed.");
        response.sendRedirect("patientDashboard.jsp");

    // ── UPDATE PATIENT PROFILE ───────────────────────────────────────────────
    } else if ("UPDATE PROFILE".equals(action)) {
        User logged = (User) session.getAttribute("loggedUser");
        User u = new User();
        u.setId(logged.getId());
        u.setName((String) session.getAttribute("p_name"));
        u.setAge((int) session.getAttribute("p_age"));
        u.setGender((String) session.getAttribute("p_gender"));
        u.setPhone((String) session.getAttribute("p_phone"));
        u.setEmail((String) session.getAttribute("p_email"));
        u.setPassword((String) session.getAttribute("p_password"));
        u.setBloodGroup((String) session.getAttribute("p_bloodGroup"));
        boolean ok = uDao.updatePatient(u);
        if (ok) { u.setRole("patient"); session.setAttribute("loggedUser", u); }
        for (String k : new String[]{"p_name","p_age","p_gender","p_phone","p_email","p_password","p_bloodGroup","pendingAction"})
            session.removeAttribute(k);
        session.setAttribute(ok ? "successMsg" : "errorMsg", ok ? "Profile updated!" : "Update failed.");
        response.sendRedirect("patientDashboard.jsp");

    } else {
        response.sendRedirect("login.jsp");
    }
%>
