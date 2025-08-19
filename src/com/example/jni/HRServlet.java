package com.example.jni;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class HRServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM requests WHERE status='PENDING_HR'"
            );
            ResultSet rs = ps.executeQuery();
            request.setAttribute("requests", rs);
            //RequestDispatcher rd = request.getRequestDispatcher("jsp/hr_dashboard.jsp");
            //rd.forward(request, response);
            response.sendRedirect(request.getContextPath() + "/jsp/hr_dashboard.jsp");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {


        int requestId = Integer.parseInt(request.getParameter("requestId"));
        String action = request.getParameter("action"); // Approve / Reject

        try (Connection conn = DBUtil.getConnection()) {
            if ("Approve".equals(action)) {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE requests SET status='PENDING_SYS_ADMIN' WHERE request_id=?"
                );
                ps.setInt(1, requestId);
                ps.executeUpdate();
            } else if ("Reject".equals(action)) {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE requests SET status='REJECTED_BY_HR' WHERE request_id=?"
                );
                ps.setInt(1, requestId);
                ps.executeUpdate();
            }
            response.sendRedirect("HRServlet");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
