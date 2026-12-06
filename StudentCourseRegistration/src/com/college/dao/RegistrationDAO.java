
package com.college.dao;

import java.sql.*;
import java.util.*;
import com.college.model.Course;
import com.college.util.DBConnection;

public class RegistrationDAO {

    // Register student for a course using transaction
    public boolean registerCourse(int studentId, int courseId) {

        String checkSql =
            "SELECT available_seats FROM courses WHERE id = ? FOR UPDATE";

        String duplicateSql =
            "SELECT id FROM registrations WHERE student_id = ? AND course_id = ?";

        String updateSql =
            "UPDATE courses SET available_seats = available_seats - 1 " +
            "WHERE id = ? AND available_seats > 0";

        String insertSql =
            "INSERT INTO registrations (student_id, course_id) VALUES (?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                // Lock course row and check seats
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, courseId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next() || rs.getInt("available_seats") <= 0) {
                            con.rollback();
                            return false;
                        }
                    }
                }

                // Check duplicate registration
                try (PreparedStatement ps = con.prepareStatement(duplicateSql)) {
                    ps.setInt(1, studentId);
                    ps.setInt(2, courseId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            con.rollback();
                            return false;
                        }
                    }
                }

                // Reduce available seats
                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, courseId);
                    if (ps.executeUpdate() == 0) {
                        con.rollback();
                        return false;
                    }
                }

                // Insert registration record
                try (PreparedStatement ps = con.prepareStatement(insertSql)) {
                    ps.setInt(1, studentId);
                    ps.setInt(2, courseId);
                    ps.executeUpdate();
                }

                con.commit();
                return true;

            } catch (SQLException e) {
                con.rollback();
                throw e;
            }

        } catch (SQLException e) {
            System.out.println("Registration Error: " + e.getMessage());
            return false;
        }
    }

    // View student's registered courses
    public List<Course> getMyCourses(int studentId) {

        List<Course> courses = new ArrayList<>();

        String sql =
            "SELECT c.* FROM courses c " +
            "JOIN registrations r ON c.id = r.course_id " +
            "WHERE r.student_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    courses.add(new Course(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("instructor"),
                        rs.getString("duration"),
                        rs.getInt("total_seats"),
                        rs.getInt("available_seats")
                    ));
                }
            }

        } catch (SQLException e) {
            System.out.println("My Courses Error: " + e.getMessage());
        }

        return courses;
    }

    // Course-wise registration report
    public Map<String, Long> getCourseReport() {

        Map<String, Long> report = new LinkedHashMap<>();

        String sql =
            "SELECT c.name, COUNT(r.id) AS total " +
            "FROM courses c LEFT JOIN registrations r " +
            "ON c.id = r.course_id GROUP BY c.id, c.name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                report.put(rs.getString("name"), rs.getLong("total"));
            }

        } catch (SQLException e) {
            System.out.println("Report Error: " + e.getMessage());
        }

        return report;
    }
}
