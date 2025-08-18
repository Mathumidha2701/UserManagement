<%@ page import="java.sql.*" %>
<%@ page import="com.example.jni.DBUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
            <th>ID</th><th>Requested By</th><th>Operation</th><th>Target User</th><th>Action</th>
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
            <td><%= rs.getInt("request_id") %></td>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("operation") %></td>
            <td><%= rs.getString("target_user") %></td>
            <td>
                <form method="post" action="../SysAdminServlet">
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

    <!-- Add User Button -->
    <button onclick="showAddUserForm()">Add User</button>

    <!-- Hidden Form -->
    <div id="addUserForm" style="display:none; margin-top:20px;">
      <form method="post" action="../AddUserServlet">
        <label>Username:</label>
        <input type="text" name="username" required><br><br>

        <label>Full Name:</label>
        <input type="text" name="fullname" required><br><br>

        <label>Department:</label>
        <select name="dept_id" required>
          <%
            Connection deptCon = null;
            Statement deptStmt = null;
            ResultSet deptRs = null;
            try {
                deptCon = DBUtil.getConnection();
                deptStmt = deptCon.createStatement();
                deptRs = deptStmt.executeQuery("SELECT dept_id, dept_name FROM departments");
                while (deptRs.next()) {
          %>
            <option value="<%= deptRs.getInt("dept_id") %>"><%= deptRs.getString("dept_name") %></option>
          <% 
                }
            } finally {
                if(deptRs != null) deptRs.close();
                if(deptStmt != null) deptStmt.close();
                if(deptCon != null) deptCon.close();
            }
          %>
        </select><br><br>

        <label>Team:</label>
        <select name="group_id" required>
          <%
            Connection teamCon = null;
            Statement teamStmt = null;
            ResultSet teamRs = null;
            try {
                teamCon = DBUtil.getConnection();
                teamStmt = teamCon.createStatement();
                teamRs = teamStmt.executeQuery("SELECT group_id, group_name FROM team");
                while (teamRs.next()) {
          %>
            <option value="<%= teamRs.getInt("group_id") %>"><%= teamRs.getString("group_name") %></option>
          <% 
                }
            } finally {
                if(teamRs != null) teamRs.close();
                if(teamStmt != null) teamStmt.close();
                if(teamCon != null) teamCon.close();
            }
          %>
        </select><br><br>

        <input type="submit" value="Submit">
        <button type="button" onclick="hideAddUserForm()">Cancel</button>
      </form>
    </div>

    <script>
    function showAddUserForm() {
      document.getElementById("addUserForm").style.display = "block";
    }
    function hideAddUserForm() {
      document.getElementById("addUserForm").style.display = "none";
    }
    </script>

</body>
</html>
