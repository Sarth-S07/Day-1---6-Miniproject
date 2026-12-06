
package com.college.dao;

import java.sql.*;
import java.util.*;
import java.util.stream.Collectors;

import com.college.model.Course;
import com.college.util.DBConnection;

public class CourseDAO {

    // Get all courses
    public List<Course> getAllCourses() {

        List<Course> courses = new ArrayList<>();

        String sql = "SELECT * FROM courses";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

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

        } catch (SQLException e) {
            System.out.println("Course Error: " + e.getMessage());
        }

        return courses;
    }

    // Add course
    public boolean addCourse(Course course) {

        String sql = "INSERT INTO courses " +
                     "(name, instructor, duration, total_seats, available_seats) " +
                     "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setInt(4, course.getTotalSeats());
            ps.setInt(5, course.getAvailableSeats());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Add Course Error: " + e.getMessage());
            return false;
        }
    }

    // Update course
    public boolean updateCourse(Course course) {

        String sql = "UPDATE courses SET name=?, instructor=?, " +
                     "duration=?, total_seats=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setInt(4, course.getTotalSeats());
            ps.setInt(5, course.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Update Course Error: " + e.getMessage());
            return false;
        }
    }

    // Delete course
    public boolean deleteCourse(int id) {

        String sql = "DELETE FROM courses WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Delete Course Error: " + e.getMessage());
            return false;
        }
    }

    // Filter courses using Stream API
    public List<Course> filterAvailableCourses() {

        return getAllCourses().stream()
                .filter(c -> c.getAvailableSeats() > 0)
                .collect(Collectors.toList());
    }

    // Sort courses by name using Comparator
    public List<Course> sortCoursesByName() {

        return getAllCourses().stream()
                .sorted(Comparator.comparing(Course::getName))
                .collect(Collectors.toList());
    }
}
