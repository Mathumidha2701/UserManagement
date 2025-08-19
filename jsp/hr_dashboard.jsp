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
    <title>HR Dashboard</title>
    <link rel="stylesheet" href="../css/style.css" />
</head>
<body>
    <h2>HR Dashboard</h2>
    <h3>Pending User Requests</h3>

    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Requested By</th>
            <th>Action</th>
            <th>Username</th>
        </tr>

        <%
            Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM requests WHERE status='PENDING_HR'"
            );
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("operation") %></td>
            <td><%= rs.getString("target_user") %></td>
            <td>
                <form method="post" action="../HRServlet">
                    <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>" />
                    <button type="submit" name="action" value="Approve">Approve</button>
                    <button type="submit" name="action" value="Reject">Reject</button>
                </form>
            </td>
        </tr>
        <%
            }
            rs.close(); ps.close(); conn.close();
        %>
    </table>

    <p><a href="request_history.jsp">View Request History</a></p>
    <p><a href="logout.jsp">Logout</a></p>
</body>
</html>
