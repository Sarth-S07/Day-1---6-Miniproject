
package com.college.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.college.dao.RegistrationDAO;
import com.college.model.Course;
import com.college.model.Student;

@WebServlet("/mycourses")
public class MyCoursesServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("student") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");

        RegistrationDAO dao = new RegistrationDAO();

        List<Course> courses = dao.getMyCourses(student.getId());

        request.setAttribute("courses", courses);

        request.getRequestDispatcher("mycourses.jsp")
               .forward(request, response);
    }
}
