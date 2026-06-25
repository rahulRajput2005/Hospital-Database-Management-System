package com.dao;

import java.sql.*;
import java.util.*;
import com.model.User;

public class UserDAO {

    private static final String URL      = "jdbc:mysql://localhost:3306/HospitalDB";
    private static final String USER     = "root";
    private static final String PASSWORD = "rahul@2005";

    public Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // ── mapRow helper ────────────────────────────────────────────────────────
    private User mapRow(ResultSet rs) throws Exception {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setName(rs.getString("name"));
        u.setAge(rs.getInt("age"));
        u.setGender(rs.getString("gender"));
        u.setPhone(rs.getString("phone"));
        u.setEmail(rs.getString("email"));
        u.setPassword(rs.getString("password"));
        u.setRole(rs.getString("role"));
        u.setSpecialization(rs.getString("specialization"));
        u.setBloodGroup(rs.getString("blood_group"));
        return u;
    }

    // ── Login ────────────────────────────────────────────────────────────────
    public User login(String email, String password) {
        User u = null;
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email); ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) { u = mapRow(rs); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return u;
    }

    // ── Check duplicate email ────────────────────────────────────────────────
    public User getUserByEmail(String email) {
        User u = null;
        String sql = "SELECT * FROM users WHERE email = ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) { u = mapRow(rs); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return u;
    }

    // ── Get user by ID ───────────────────────────────────────────────────────
    public User getUserById(int id) {
        User u = null;
        String sql = "SELECT * FROM users WHERE id = ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) { u = mapRow(rs); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return u;
    }

    // ── Register patient (self) ──────────────────────────────────────────────
    public boolean registerPatient(User u) {
        String sql = "INSERT INTO users (name, age, gender, phone, email, password, role, blood_group, specialization) VALUES (?,?,?,?,?,?,'patient',?,NULL)";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setInt(2, u.getAge());
            ps.setString(3, u.getGender());
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getEmail());
            ps.setString(6, u.getPassword());
            ps.setString(7, u.getBloodGroup());
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Add doctor (admin only) ──────────────────────────────────────────────
    public boolean addDoctor(User u) {
        String sql = "INSERT INTO users (name, age, gender, phone, email, password, role, specialization, blood_group) VALUES (?,?,?,?,?,?,'doctor',?,NULL)";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setInt(2, u.getAge());
            ps.setString(3, u.getGender());
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getEmail());
            ps.setString(6, u.getPassword());
            ps.setString(7, u.getSpecialization());
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Update doctor ────────────────────────────────────────────────────────
    public boolean updateDoctor(User u) {
        String sql = "UPDATE users SET name=?, age=?, gender=?, phone=?, email=?, password=?, specialization=? WHERE id=? AND role='doctor'";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setInt(2, u.getAge());
            ps.setString(3, u.getGender());
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getEmail());
            ps.setString(6, u.getPassword());
            ps.setString(7, u.getSpecialization());
            ps.setInt(8, u.getId());
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Delete doctor ────────────────────────────────────────────────────────
    public boolean deleteDoctor(int id) {
        String sql = "DELETE FROM users WHERE id = ? AND role = 'doctor'";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Update patient profile (self) ────────────────────────────────────────
    public boolean updatePatient(User u) {
        String sql = "UPDATE users SET name=?, age=?, gender=?, phone=?, email=?, password=?, blood_group=? WHERE id=? AND role='patient'";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setInt(2, u.getAge());
            ps.setString(3, u.getGender());
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getEmail());
            ps.setString(6, u.getPassword());
            ps.setString(7, u.getBloodGroup());
            ps.setInt(8, u.getId());
            int rows = ps.executeUpdate();
            ps.close(); con.close();
            return rows > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ── Get all doctors (paginated) ──────────────────────────────────────────
    public List<User> getAllDoctors(int offset, int limit) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = 'doctor' ORDER BY name LIMIT ? OFFSET ?";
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

    // ── Get all patients (paginated) ─────────────────────────────────────────
    public List<User> getAllPatients(int offset, int limit) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = 'patient' ORDER BY name LIMIT ? OFFSET ?";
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

    // ── Counts for dashboard ─────────────────────────────────────────────────
    public int countByRole(String role) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM users WHERE role = ?";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, role);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) { count = rs.getInt(1); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // ── Total doctors / patients for pagination ──────────────────────────────
    public int totalDoctors() { return countByRole("doctor"); }
    public int totalPatients() { return countByRole("patient"); }

    // ── All doctors (no pagination — for dropdowns) ──────────────────────────
    public List<User> getAllDoctorsForDropdown() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = 'doctor' ORDER BY name";
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) { list.add(mapRow(rs)); }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
