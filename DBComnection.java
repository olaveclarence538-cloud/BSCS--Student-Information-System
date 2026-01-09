package com.bscs.sis;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class StudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try (Connection conn = DBConnection.getConnection()) {
            if ("add".equals(action)) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                double gpa = Double.parseDouble(request.getParameter("gpa"));
                PreparedStatement ps = conn.prepareStatement("INSERT INTO students (name, email, gpa) VALUES (?, ?, ?)");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setDouble(3, gpa);
                ps.executeUpdate();
            } else if ("update".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                double gpa = Double.parseDouble(request.getParameter("gpa"));
                PreparedStatement ps = conn.prepareStatement("UPDATE students SET name=?, email=?, gpa=? WHERE student_id=?");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setDouble(3, gpa);
                ps.setInt(4, id);
                ps.executeUpdate();
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                PreparedStatement ps = conn.prepareStatement("DELETE FROM students WHERE student_id=?");
                ps.setInt(1, id);
                ps.executeUpdate();
            }
            response.sendRedirect("index.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // For fetching data (used in JSP)
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}