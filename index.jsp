<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Welcome to User Management System</h1>
        <p>Login below to continue:</p>
        <a href="jsp/login.jsp" class="btn">Login</a>

        <hr>

        <!--<p><a href="ListUsersServlet" class="btn">Click here to see all local users</a></p>

        <%
            // If users were forwarded from servlet, display them here
            java.util.List<String> users = (java.util.List<String>) request.getAttribute("users");
            if (users != null) {
        %>
            <h2>Local Users</h2>
            <ul>
            <% for (String user : users) { %>
                <li><%= user %></li>
            <% } %>
            </ul>
        <% } %>
        -->
        
    </div>
</body>
</html>
