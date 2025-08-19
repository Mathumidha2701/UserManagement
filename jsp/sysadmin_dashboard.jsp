<%@ page import="java.sql.*" %>
<%@ page import="com.example.jni.DBUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache");                                   // HTTP 1.0
    response.setDateHeader("Expires", 0);                                       // Proxies

    String user = (String) session.getAttribute("username");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/slogin.jsp");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>SysAdmin Dashboard</title>
    <link rel="stylesheet" href="../css/style.css" />
</head>
<body>
    <h2>SysAdmin - Pending Requests</h2>
    <table border="1">
        <tr>
            <th>Requested By</th><th>Operation</th><th>Target User</th><th>Action</th>
        </tr>
        <%
            Connection con = null;
            Statement st = null;
            ResultSet rs = null;
            try {
                con = DBUtil.getConnection();
                st = con.createStatement();
                rs = st.executeQuery("SELECT * FROM requests WHERE status='PENDING_SYS_ADMIN'");
                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("operation") %></td>
            <td><%= rs.getString("target_user") %></td>
            <td>
                <form method="post" action="<%= request.getContextPath() %>/SysAdminServlet">
                    <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>">
                    <input type="submit" value="Approve & Execute">
                </form>
            </td>
        </tr>
        <% 
                }
            } finally {
                if(rs != null) rs.close();
                if(st != null) st.close();
                if(con != null) con.close();
            }
        %>
    </table>

    <br><br>
  
    <form action="<%= request.getContextPath() %>/ManageUsersServlet" method="get">
        <button type="submit">Manage Users</button>
    </form>

    <br><br>
    <p><a href="logout.jsp">Logout</a></p>
</body>
</html>

