<%@ page import="java.sql.*,com.example.jni.DBUtil" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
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
            <th>Request ID</th>
            <th>Username</th>
            <th>Requested By</th>
            <th>Action</th>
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
            <td><%= rs.getInt("request_id") %></td>
            <td><%= rs.getString("target_user") %></td>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("operation") %></td>
            <td><%= rs.getString("status") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
        </tr>
        <%
            }
            rs.close(); ps.close(); conn.close();
        %>
    </table>

    <p><a href="admin_dashboard.jsp">Back to Dashboard</a></p>
    <p><a href="/logout.jsp">Logout</a></p>
</body>
</html>
