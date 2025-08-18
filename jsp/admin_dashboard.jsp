<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="../css/style.css">
    <script>
    var contextPath = "<%= request.getContextPath() %>";
</script>
<script src="<%= request.getContextPath() %>/js/script.js"></script>

</head>
<body>
    <h2>Welcome Admin - Manage Users</h2>

    <button onclick="showForm('create')">Create User</button>
    <button onclick="showForm('delete')">Delete User</button>
    <button onclick="showForm('update')">Update User</button>

    <div id="formContainer"></div>
    <p><a href="request_history.jsp">View Request History</a></p>
</body>
</html>
