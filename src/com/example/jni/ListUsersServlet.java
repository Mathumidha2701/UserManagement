package com.example.jni;

import com.example.jni.UserManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ListUsersServlet extends HttpServlet {
    private UserManager um = new UserManager();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<String> users = um.listAllUsers();
            request.setAttribute("users", users);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("users", java.util.Arrays.asList("Error fetching users"));
        }

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
