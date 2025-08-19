package com.example.jni;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class UpdateUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("user_id"));
        int deptId = Integer.parseInt(request.getParameter("dept_id"));
        int groupId = Integer.parseInt(request.getParameter("group_id"));

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
                     "UPDATE users SET dept_id=?, group_id=? WHERE user_id=?")) {

            stmt.setInt(1, deptId);
            stmt.setInt(2, groupId);
            stmt.setInt(3, userId);
            stmt.executeUpdate();

        } catch (Exception e) {
            throw new ServletException(e);
        }

        response.sendRedirect(request.getContextPath() + "/ManageUsersServlet");
    }
}
