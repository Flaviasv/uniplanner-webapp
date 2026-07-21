<%@ page import="uniplanner.User, uniplanner.Task" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Task task = (Task) request.getAttribute("task");
%>
<!DOCTYPE html>
<html>
<head>
    <title>UniPlanner - Edit Task</title>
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
    </style>
</head>
<body>
    <div class="box">
        <h2>Edit Task</h2>

        <form method="post" action="<%= request.getContextPath() %>/tasks">
            <input type="hidden" name="action" value="edit">
            <input type="hidden" name="id" value="<%= task.getId() %>">

            <label>Title</label>
            <input type="text" name="title" value="<%= task.getTitle() %>" required>

            <label>Course</label>
            <input type="text" name="course" value="<%= task.getCourse() %>" required>

            <label>Due Date</label>
            <input type="date" name="dueDate" value="<%= task.getDueDate() %>" required>

            <label>Priority</label>
            <select name="priority" required>
                <option value="High" <%= task.getPriority().equals("High") ? "selected" : "" %>>High</option>
                <option value="Medium" <%= task.getPriority().equals("Medium") ? "selected" : "" %>>Medium</option>
                <option value="Low" <%= task.getPriority().equals("Low") ? "selected" : "" %>>Low</option>
            </select>

            <label>Status</label>
            <select name="status" required>
                <option value="To Do" <%= task.getStatus().equals("To Do") ? "selected" : "" %>>To Do</option>
                <option value="In Progress" <%= task.getStatus().equals("In Progress") ? "selected" : "" %>>In Progress</option>
                <option value="Completed" <%= task.getStatus().equals("Completed") ? "selected" : "" %>>Completed</option>
            </select>

            <input type="submit" value="Save Changes">
            <a href="<%= request.getContextPath() %>/dashboard">Cancel</a>
        </form>
    </div>
</body>
</html>
