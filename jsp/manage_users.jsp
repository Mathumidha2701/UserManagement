<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection,java.sql.Statement,java.sql.ResultSet" %>
<%@ page import="com.example.jni.DBUtil" %>
<%@ page import="com.example.jni.UserManager" %>
<%@ page import="java.util.List" %>


<!DOCTYPE html>
<html>
<head>
    <title>Manage Users</title>
    <link rel="stylesheet" href="../css/style.css" />
</head>
<body>
    <h2>Manage Users</h2>
    <table border="1">
    <tr>
        <th>Username</th><th>Department</th><th>Team</th><th>Action</th>
    </tr>
    <%
        List<Map<String,Object>> users = (List<Map<String,Object>>) request.getAttribute("users");
        if (users != null) {
            for (Map<String,Object> user : users) {
    %>
    <tr>
        <td><%= user.get("username") %></td>
        <td><%= user.get("dept_name") %></td>
        <td><%= user.get("group_name") %></td>
        <td>
            
            <button type="button" onclick="showUpdateUserForm(
                '<%= user.get("user_id") %>',
                '<%= user.get("username") %>',
                '<%= user.get("dept_id") %>',
                '<%= user.get("group_id") %>'
            )">Update</button>

            
            <form action="<%= request.getContextPath() %>/DeleteUserServlet" method="post" style="display:inline;">
                <input type="hidden" name="user_id" value="<%= user.get("user_id") %>">
                <input type="submit" value="Delete" onclick="return confirm('Delete this user?');">
            </form>
        </td>
    </tr>
    <%
            }
        }
    %>
</table>

    <br><br>


<div id="updateUserForm" style="display:none; margin-top:20px;">
    <form method="post" action="<%= request.getContextPath() %>/UpdateUserServlet">
        <input type="hidden" name="user_id" id="update_user_id">

        <label>Username:</label>
        <input type="text" id="update_username" name="username" readonly>
        <br><br>

        
        <label>Department:</label>
        <select name="dept_id" id="update_dept" required>
            <%
                Connection deptCon = DBUtil.getConnection();
                Statement deptStmt = deptCon.createStatement();
                ResultSet deptRs = deptStmt.executeQuery("SELECT dept_id, dept_name FROM departments");
                while (deptRs.next()) {
            %>
                <option value="<%= deptRs.getInt("dept_id") %>"><%= deptRs.getString("dept_name") %></option>
            <%
                }
                deptRs.close(); deptStmt.close(); deptCon.close();
            %>
        </select>
        <br><br>

        
        <label>Team:</label>
        <select name="group_id" id="update_group" required>
            <%
                Connection teamCon = DBUtil.getConnection();
                Statement teamStmt = teamCon.createStatement();
                ResultSet teamRs = teamStmt.executeQuery("SELECT group_id, group_name FROM team");
                while (teamRs.next()) {
            %>
                <option value="<%= teamRs.getInt("group_id") %>"><%= teamRs.getString("group_name") %></option>
            <%
                }
                teamRs.close(); teamStmt.close(); teamCon.close();
            %>
        </select>
        <br><br>

        <input type="submit" value="Update">
        <button type="button" onclick="hideUpdateUserForm()">Cancel</button>
    </form>
</div>


   
<button onclick="showAddUserForm()">Add User</button>


<div id="addUserForm" style="display:none; margin-top:20px;">
    <form method="post" action="<%= request.getContextPath() %>/AddUserServlet">

       
        <label>Username:</label>
        <select name="username" required>
            <option value="">-- Select a Local User --</option>
            <%
                UserManager um = new UserManager();
                List<String> localusers = um.listAllUsers();
                if (localusers != null) {
                    for (String u : localusers) {
            %>
                <option value="<%= u %>"><%= u %></option>
            <%
                    }
                }
            %>
        </select>
        <br><br>

        
        <label>Department:</label>
        <select name="dept_id" required>
            <%
                Connection deptCon1 = null;
                Statement deptStmt1 = null;
                ResultSet deptRs1 = null;
                try {
                    deptCon1 = DBUtil.getConnection();
                    deptStmt1 = deptCon1.createStatement();
                    deptRs1 = deptStmt1.executeQuery("SELECT dept_id, dept_name FROM departments");
                    while (deptRs1.next()) {
            %>
                <option value="<%= deptRs1.getInt("dept_id") %>"><%= deptRs1.getString("dept_name") %></option>
            <%
                    }
                } finally {
                    if (deptRs1 != null) deptRs1.close();
                    if (deptStmt1 != null) deptStmt1.close();
                    if (deptCon1 != null) deptCon1.close();
                }
            %>
        </select>
        <br><br>

        
        <label>Team:</label>
        <select name="group_id" required>
            <%
                Connection teamCon1 = null;
                Statement teamStmt1 = null;
                ResultSet teamRs1 = null;
                try {
                    teamCon1 = DBUtil.getConnection();
                    teamStmt1 = teamCon1.createStatement();
                    teamRs1 = teamStmt1.executeQuery("SELECT group_id, group_name FROM team");
                    while (teamRs1.next()) {
            %>
                <option value="<%= teamRs1.getInt("group_id") %>"><%= teamRs1.getString("group_name") %></option>
            <%
                    }
                } finally {
                    if (teamRs1 != null) teamRs1.close();
                    if (teamStmt1 != null) teamStmt1.close();
                    if (teamCon1 != null) teamCon1.close();
                }
            %>
        </select>
        <br><br>

        <input type="submit" value="Submit">
        <button type="button" onclick="hideAddUserForm()">Cancel</button>
    </form>
</div>


<br><br>
<p><a href="logout.jsp">Logout</a></p>

<script>
    function showUpdateUserForm(userId, username, deptId, groupId) {
        document.getElementById("updateUserForm").style.display = "block";
        document.getElementById("update_user_id").value = userId;
        document.getElementById("update_username").value = username;

    
        let deptDropdown = document.getElementById("update_dept");
        for (let i=0; i<deptDropdown.options.length; i++) {
            if (deptDropdown.options[i].value.trim() == deptId.trim()) {
                deptDropdown.options[i].selected = true;
                break;
            }
        }

        
        let groupDropdown = document.getElementById("update_group");
        for (let i=0; i<groupDropdown.options.length; i++) {
            if (groupDropdown.options[i].value == groupId) {
                groupDropdown.options[i].selected = true;
                break;
            }
        }
    }

    function hideUpdateUserForm() {
        document.getElementById("updateUserForm").style.display = "none";
    }

    function showAddUserForm() {
        document.getElementById("addUserForm").style.display = "block";
    }
    function hideAddUserForm() {
        document.getElementById("addUserForm").style.display = "none";
    }
</script>

</body>
</html>
