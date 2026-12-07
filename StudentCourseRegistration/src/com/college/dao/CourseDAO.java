
package com.college.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.college.model.Course;
import com.college.util.DBConnection;

public class CourseDAO {

    // Retrieve all courses
    public List<Course> getAllCourses() {

        List<Course> courses = new ArrayList<>();

        String sql = "SELECT * FROM courses";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Course course = new Course(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("instructor"),
                    rs.getString("duration"),
                    rs.getInt("total_seats"),
                    rs.getInt("available_seats")
                );

                courses.add(course);
            }

        } catch (SQLException e) {
            System.out.println("Get Courses Error: " + e.getMessage());
        }

        return courses;
    }


    // Add a new course
    public boolean addCourse(Course course) {

        String sql = "INSERT INTO courses "
                   + "(name, instructor, duration, total_seats, available_seats) "
                   + "VALUES (?, ?, ?, ?, ?)";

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


    // Update an existing course
    public boolean updateCourse(Course course) {

        String sql = "UPDATE courses SET "
                   + "name=?, instructor=?, duration=?, total_seats=? "
                   + "WHERE id=?";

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


    // Delete a course only if no students are registered
    public boolean deleteCourse(int id) {

        String checkSql =
            "SELECT COUNT(*) FROM registrations WHERE course_id=?";

        String deleteSql =
            "DELETE FROM courses WHERE id=?";

        try (Connection con = DBConnection.getConnection()) {

            try (PreparedStatement check =
                     con.prepareStatement(checkSql)) {

                check.setInt(1, id);

                try (ResultSet rs = check.executeQuery()) {

                    if (rs.next() && rs.getInt(1) > 0) {
                        System.out.println(
                            "Cannot delete: Students are registered in this course."
                        );
                        return false;
                    }
                }
            }

            try (PreparedStatement ps =
                     con.prepareStatement(deleteSql)) {

                ps.setInt(1, id);

                return ps.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            System.out.println("Delete Course Error: " + e.getMessage());
            return false;
        }
    }
    // Retrieve only courses with available seats
public List<Course> filterAvailableCourses() {

    List<Course> courses = new ArrayList<>();

    String sql = "SELECT * FROM courses WHERE available_seats > 0";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            Course course = new Course(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("instructor"),
                rs.getString("duration"),
                rs.getInt("total_seats"),
                rs.getInt("available_seats")
            );

            courses.add(course);
        }

    } catch (SQLException e) {
        System.out.println("Filter Courses Error: " + e.getMessage());
    }

    return courses;
}
}
