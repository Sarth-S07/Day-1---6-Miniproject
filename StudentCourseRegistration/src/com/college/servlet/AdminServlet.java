
package com.college.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.college.dao.CourseDAO;
import com.college.dao.RegistrationDAO;
import com.college.model.Course;
import com.college.model.Student;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("student") == null ||
            !"ADMIN".equals(
                ((Student) session.getAttribute("student")).getRole())) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        CourseDAO courseDAO = new CourseDAO();
        RegistrationDAO registrationDAO = new RegistrationDAO();

        List<Course> courses = courseDAO.getAllCourses();
        Map<String, Long> report = registrationDAO.getCourseReport();

        request.setAttribute("courses", courses);
        request.setAttribute("report", report);

        request.getRequestDispatcher("/admin/dashboard.jsp")
               .forward(request, response);
    }


    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("student") == null ||
            !"ADMIN".equals(
                ((Student) session.getAttribute("student")).getRole())) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        CourseDAO dao = new CourseDAO();

        String action = request.getParameter("action");

        if ("add".equals(action)) {

            int seats = Integer.parseInt(
                request.getParameter("totalSeats"));

            Course course = new Course(
                0,
                request.getParameter("name"),
                request.getParameter("instructor"),
                request.getParameter("duration"),
                seats,
                seats
            );

            if (dao.addCourse(course)) {
                session.setAttribute("message",
                    "Course added successfully!");
            } else {
                session.setAttribute("error",
                    "Unable to add course.");
            }

        } else if ("update".equals(action)) {

            Course course = new Course(
                Integer.parseInt(request.getParameter("id")),
                request.getParameter("name"),
                request.getParameter("instructor"),
                request.getParameter("duration"),
                Integer.parseInt(request.getParameter("totalSeats")),
                0
            );

            if (dao.updateCourse(course)) {
                session.setAttribute("message",
                    "Course updated successfully!");
            } else {
                session.setAttribute("error",
                    "Unable to update course.");
            }

        } else if ("delete".equals(action)) {

            int id = Integer.parseInt(
                request.getParameter("id"));

            if (dao.deleteCourse(id)) {
                session.setAttribute("message",
                    "Course deleted successfully!");
            } else {
                session.setAttribute("error",
                    "Cannot delete this course because students are registered in it.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }
}
