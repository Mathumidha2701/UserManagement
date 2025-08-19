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
        int deptId = Integer.parseInt(request.getParameter("dept_id"));
        int groupId = Integer.parseInt(request.getParameter("group_id"));

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
                     "INSERT INTO users (username, dept_id, group_id) VALUES (?, ?, ?)")) {

            stmt.setString(1, username);
            stmt.setInt(2, deptId);
            stmt.setInt(3, groupId);
            stmt.executeUpdate();

        } catch (Exception e) {
            throw new ServletException(e);
        }

        // Redirect back to ManageUsersServlet
        response.sendRedirect(request.getContextPath() + "/ManageUsersServlet");
    }
}
