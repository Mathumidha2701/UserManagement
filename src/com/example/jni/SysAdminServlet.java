
package com.example.jni;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

public class SysAdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UserManager um = new UserManager();

    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<String> localUsers = um.listAllUsers();
            request.setAttribute("localUsers", localUsers);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("localUsers", null);
        }
        RequestDispatcher rd = request.getRequestDispatcher("/jsp/sysadmin_dashboard.jsp");
        rd.forward(request, response);
    }

    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int requestId = Integer.parseInt(request.getParameter("requestId"));
        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM requests WHERE request_id=?");
            ps.setInt(1, requestId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String op = rs.getString("operation");
                String target = rs.getString("target_user");
                String password = rs.getString("password");
                String newpassword = rs.getString("newpassword");
                boolean success = false;

                if ("ADD_USER".equals(op)) {
                    success = um.createUser(target, password);
                } else if ("DELETE_USER".equals(op)) {
                    success = um.deleteUser(target);
                } else if ("UPDATE_USER".equals(op)) {
                    success = um.updateUser(target, newpassword);
                }

                PreparedStatement upd = con.prepareStatement(
                        "UPDATE requests SET status=?, updated_at=NOW() WHERE request_id=?");
                upd.setString(1, success ? "EXECUTED" : "REJECTED_BY_SYSADMIN");
                upd.setInt(2, requestId);
                upd.executeUpdate();
                upd.close();
            }

            con.close();
            response.sendRedirect(request.getContextPath() + "/SysAdminServlet"); 
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
