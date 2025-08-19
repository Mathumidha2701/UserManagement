package com.example.jni;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class ManageUsersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> users = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
     Statement stmt = con.createStatement();
     ResultSet rs = stmt.executeQuery(
         "SELECT u.user_id, u.username, d.dept_name, t.group_name " +
         "FROM users u " +
         "JOIN departments d ON u.dept_id = d.dept_id " +
         "JOIN team t ON u.group_id = t.group_id")) {
    
    while (rs.next()) {
        Map<String,Object> user = new HashMap<>();
        user.put("user_id", rs.getInt("user_id"));
        user.put("username", rs.getString("username"));
        user.put("dept_name", rs.getString("dept_name"));
        user.put("group_name", rs.getString("group_name"));
        users.add(user);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("users", users);
        RequestDispatcher rd = request.getRequestDispatcher("/jsp/manage_users.jsp");
        rd.forward(request, response);
    }
}
