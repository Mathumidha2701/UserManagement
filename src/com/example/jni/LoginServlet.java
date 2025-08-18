package com.example.jni;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    UserManager um = new UserManager();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // 1. Check Windows login via JNI
            if (!um.validateWindowsUser(username, password)) {
                response.getWriter().println("Invalid User");
                return;
            }

            // 2. Check if Windows Admin
            if (um.isWindowsAdmin(username)) {
                request.getSession().setAttribute("username", username);
                response.sendRedirect(request.getContextPath() + "/jsp/sysadmin_dashboard.jsp");
                return;
            }

            // 3. Check in application users table
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT group_id FROM users WHERE username=?");
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int groupId = rs.getInt("group_id");
                request.getSession().setAttribute("username", username);

                if (groupId == 1) { // Admin_group
                    response.sendRedirect(request.getContextPath() + "/jsp/admin_dashboard.jsp");
                } else if (groupId == 2) { // HR_group
                    response.sendRedirect(request.getContextPath() + "/jsp/hr_dashboard.jsp");
                }
            } else {
                response.getWriter().println("Your are Non admin User");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
