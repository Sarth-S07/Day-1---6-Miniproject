
package com.college.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.college.dao.RegistrationDAO;
import com.college.model.Student;

@WebServlet("/course-register")
public class CourseRegistrationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("student") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");

        int courseId = Integer.parseInt(
            request.getParameter("courseId")
        );

        RegistrationDAO dao = new RegistrationDAO();

        boolean success = dao.registerCourse(
            student.getId(), courseId
        );

        if (success) {
            response.sendRedirect("mycourses?success=1");
        } else {
            response.sendRedirect("courses?error=1");
        }
    }
}
