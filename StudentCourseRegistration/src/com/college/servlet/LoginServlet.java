
package com.college.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.college.dao.StudentDAO;
import com.college.model.Student;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        StudentDAO dao = new StudentDAO();
        Student student = dao.login(email, password);

        if (student != null) {

            HttpSession session = request.getSession();
            session.setAttribute("student", student);

            if ("ADMIN".equals(student.getRole())) {
                response.sendRedirect("admin");
            } else {
                response.sendRedirect("courses");
            }

        } else {
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);
        }
    }
}
