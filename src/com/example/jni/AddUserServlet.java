package com.example.jni;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;

public class AddUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String fullname = request.getParameter("fullname");
        int deptId = Integer.parseInt(request.getParameter("dept_id"));
        int groupId = Integer.parseInt(request.getParameter("group_id"));

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/user_management", "root", "Mathu@27");

            String sql = "INSERT INTO users (username, full_name, dept_id, group_id) VALUES (?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, fullname);
            stmt.setInt(3, deptId);
            stmt.setInt(4, groupId);

            int rows = stmt.executeUpdate();

            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            if (rows > 0) {
                out.println("<p style='color:green;'>User added successfully!</p>");
            } else {
                out.println("<p style='color:red;'>Failed to add user.</p>");
            }

        } catch (Exception e) {
            throw new ServletException(e);
        } finally {
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
