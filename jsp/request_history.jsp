<%@ page import="java.sql.*,com.example.jni.DBUtil" %>
<%@ page session="true" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache");                                   // HTTP 1.0
    response.setDateHeader("Expires", 0);                                       // Proxies

    String user = (String) session.getAttribute("username");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return; 
    }
%>
<html>
<head>
    <title>Request History</title>
    <link rel="stylesheet" href="../css/style.css" />
</head>
<body>
    <h2>Request History</h2>

    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Requested By</th>
            <th>Action</th>
            <th>Username</th>
            <th>Status</th>
            <th>Created At</th>
        </tr>

        <%
            Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM requests ORDER BY created_at DESC"
            );
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("operation") %></td>
            <td><%= rs.getString("target_user") %></td>
            <td><%= rs.getString("status") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
        </tr>
        <%
            }
            rs.close(); ps.close(); conn.close();
        %>
    </table>

    <%
    String role = (String) session.getAttribute("role");  
    String dashboardPage = "#";  

    if ("admin".equalsIgnoreCase(role)) {
        dashboardPage = "admin_dashboard.jsp";
    } else if ("hr".equalsIgnoreCase(role)) {
        dashboardPage = "hr_dashboard.jsp";
    } else if ("sysadmin".equalsIgnoreCase(role)) {
        dashboardPage = "sysadmin_dashboard.jsp";
    }
%>

<p><a href="<%= dashboardPage %>">Back to Dashboard</a></p>
    <p><a href="logout.jsp">Logout</a></p>
</body>
</html>
