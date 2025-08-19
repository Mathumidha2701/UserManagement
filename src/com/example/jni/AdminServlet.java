package com.example.jni;

import com.example.jni.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;

public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String action = request.getParameter("action");   // CREATE / DELETE
        String operation = "";

if ("create".equalsIgnoreCase(action)) {
    operation = "ADD_USER";
} else if ("delete".equalsIgnoreCase(action)) {
    operation = "DELETE_USER";
} else if ("update".equalsIgnoreCase(action)) {
    operation = "UPDATE_USER";
}
        String targetUser = request.getParameter("targetUser");
        String password = request.getParameter("password"); // for CREATE
        String newpassword = request.getParameter("newpassword"); // for UPDATE

        
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        int requestedBy = 0;
        try (Connection conn = DBUtil.getConnection()) {

            int deptId = 0, groupId = 0;
            String fetchSql = "SELECT user_id,dept_id, group_id FROM users WHERE username = ?";
            try (PreparedStatement ps = conn.prepareStatement(fetchSql)) {
                ps.setString(1,username);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    requestedBy=rs.getInt("user_id");
                    deptId = rs.getInt("dept_id");
                    groupId = rs.getInt("group_id");
                }
            }
           
            String sql = "INSERT INTO requests (requested_by, operation, target_user, dept_id, group_id, password, newpassword, status, created_at) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, 'PENDING_HR', NOW())";

            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, username);
                ps.setString(2, operation);
                ps.setString(3, targetUser);
                ps.setInt(4, deptId);
                ps.setInt(5, groupId);
                ps.setString(6, password);
                ps.setString(7, newpassword);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    response.getWriter().println("Request submitted successfully!");
                } else {
                    response.getWriter().println("Failed to submit request.");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
