<%@ page import="uniplanner.User" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>UniPlanner - Add Task</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eeeeee;
        }
        .box {
            width: 350px;
            margin: 40px auto;
            background-color: white;
            border: 1px solid #999999;
            padding: 20px;
        }
        label {
            font-weight: bold;
        }
        input[type="text"], input[type="date"], select {
            width: 100%;
            padding: 6px;
            margin-top: 4px;
            margin-bottom: 12px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            padding: 8px 16px;
            background-color: #336699;
            color: white;
            border: none;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Add Task</h2>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <p class="error"><%= error %></p>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/tasks">
            <input type="hidden" name="action" value="add">

            <label>Title</label>
            <input type="text" name="title" required>

            <label>Course</label>
            <input type="text" name="course" required>

            <label>Due Date</label>
            <input type="date" name="dueDate" required>

            <label>Priority</label>
            <select name="priority" required>
                <option value="High">High</option>
                <option value="Medium">Medium</option>
                <option value="Low">Low</option>
            </select>

            <label>Status</label>
            <select name="status" required>
                <option value="To Do">To Do</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>

            <input type="submit" value="Add Task">
            <a href="<%= request.getContextPath() %>/dashboard">Cancel</a>
        </form>
    </div>
</body>
</html>
