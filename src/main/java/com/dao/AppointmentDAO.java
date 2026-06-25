package com.dao;

import java.sql.*;
import java.util.*;
import com.model.Appointment;

public class AppointmentDAO {

    private static final String URL      = "jdbc:mysql://localhost:3306/HospitalDB";
    private static final String USER     = "root";
    private static final String PASSWORD = "rahul@2005";

    public Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // ── mapRow helper ────────────────────────────────────────────────────────
    private Appointment mapRow(ResultSet rs) throws Exception {
        Appointment a = new Appointment();
        a.setId(rs.getInt("a.id"));
        a.setPatientId(rs.getInt("a.patient_id"));
        a.setDoctorId(rs.getInt("a.doctor_id"));
        a.setAppointmentDate(rs.getString("a.appointment_date"));
        a.setAppointmentTime(rs.getString("a.appointment_time"));
        a.setReason(rs.getString("a.reason"));
        a.setStatus(rs.getString("a.status"));
        a.setPatientName(rs.getString("patient_name"));
        a.setDoctorName(rs.getString("doctor_name"));
        a.setDoctorSpecialization(rs.getString("specialization"));
        return a;
    }

    // ── Base JOIN query ──────────────────────────────────────────────────────
    private static final String BASE_SELECT =
        "SELECT a.id, a.patient_id, a.doctor_id, a.appointment_date, a.appointment_time, " +
        "a.reason, a.status, " +
        "p.name AS patient_name, d.name AS doctor_name, d.specialization " +
        "FROM appointments a " +
        "JOIN users p ON a.patient_id = p.id " +
        "JOIN users d ON a.doctor_id  = d.id ";

    // ── Book appointment ─────────────────────────────────────────────────────
    public boolean bookAppointment(Appointment a) {
        String sql = "INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES (?,?,?,?,?,'Scheduled')";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, a.getPatientId());
            ps.setInt(2, a.getDoctorId());
            ps.setString(3, a.getAppointmentDate());
            ps.setString(4, a.getAppointmentTime());
            ps.setString(5, a.getReason());
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Cancel appointment (patient) ─────────────────────────────────────────
    public boolean cancelAppointment(int appointmentId, int patientId) {
        String sql = "UPDATE appointments SET status='Cancelled' WHERE id=? AND patient_id=? AND status='Scheduled'";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, appointmentId); ps.setInt(2, patientId);
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Update status (doctor) ───────────────────────────────────────────────
    public boolean updateStatus(int appointmentId, int doctorId, String status) {
        String sql = "UPDATE appointments SET status=? WHERE id=? AND doctor_id=?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status); ps.setInt(2, appointmentId); ps.setInt(3, doctorId);
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Get appointments for a patient (paginated) ───────────────────────────
    public List<Appointment> getByPatient(int patientId, int offset, int limit) {
        List<Appointment> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE a.patient_id = ? ORDER BY a.appointment_date DESC, a.appointment_time DESC LIMIT ? OFFSET ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, patientId); ps.setInt(2, limit); ps.setInt(3, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) { list.add(mapRow(rs)); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Get appointments for a doctor (paginated) ────────────────────────────
    public List<Appointment> getByDoctor(int doctorId, int offset, int limit) {
        List<Appointment> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE a.doctor_id = ? ORDER BY a.appointment_date DESC, a.appointment_time DESC LIMIT ? OFFSET ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId); ps.setInt(2, limit); ps.setInt(3, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) { list.add(mapRow(rs)); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Get all appointments (admin, paginated) ──────────────────────────────
    public List<Appointment> getAllAppointments(int offset, int limit) {
        List<Appointment> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY a.appointment_date DESC, a.appointment_time DESC LIMIT ? OFFSET ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, limit); ps.setInt(2, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) { list.add(mapRow(rs)); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Counts ───────────────────────────────────────────────────────────────
    public int totalAppointments() {
        int count = 0;
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM appointments");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public int countByPatient(int patientId) {
        int count = 0;
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM appointments WHERE patient_id = ?");
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public int countByDoctor(int doctorId) {
        int count = 0;
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM appointments WHERE doctor_id = ?");
            ps.setInt(1, doctorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public int countByStatus(String status) {
        int count = 0;
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM appointments WHERE status = ?");
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // ── Get single appointment by ID ─────────────────────────────────────────
    public Appointment getById(int id) {
        Appointment a = null;
        String sql = BASE_SELECT + "WHERE a.id = ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) { a = mapRow(rs); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return a;
    }
}
