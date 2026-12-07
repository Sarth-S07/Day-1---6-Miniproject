
package com.college.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.college.dao.StudentDAO;
import com.college.model.Student;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");

        Student student = new Student(
            0, name, email, password, mobile, "STUDENT"
        );

        StudentDAO dao = new StudentDAO();

        if (dao.registerStudent(student)) {
            response.sendRedirect("login.jsp?success=1");
        } else {
            request.setAttribute(
                "error", "Registration failed. Email may already exist."
            );
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }
}
