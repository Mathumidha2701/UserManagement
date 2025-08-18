function showForm(action) {
    let formHtml = "";
    if (action === "create") {
        formHtml = `
            <form method="post" action="${contextPath}/AdminServlet">
                <input type="hidden" name="action" value="create">
                Username: <input type="text" name="targetUser"><br>
                Password: <input type="password" name="password"><br>
                <button type="submit">Submit</button>
            </form>`;
    } else if (action === "delete") {
        formHtml = `
           <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
                <input type="hidden" name="action" value="delete">
                Username: <input type="text" name="targetUser"><br>
                <button type="submit">Submit</button>
            </form>`;
    } else if (action === "update") {
        formHtml = `
            <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
                <input type="hidden" name="action" value="update">
                Username: <input type="text" name="targetUser"><br>
                New Password: <input type="password" name="newpassword"><br>
                <button type="submit">Submit</button>
            </form>`;
    }
    document.getElementById("formContainer").innerHTML = formHtml;
}
