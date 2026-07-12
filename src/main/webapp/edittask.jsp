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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>UniPlanner - Edit Task</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        nav { background: #2c3e50; color: white; padding: 14px 24px; display: flex; justify-content: space-between; align-items: center; }
        nav h1 { font-size: 20px; }
        nav a { color: #e74c3c; text-decoration: none; font-size: 14px; }
        .container { max-width: 500px; margin: 40px auto; padding: 0 16px; }
        .card { background: white; padding: 32px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { color: #2c3e50; margin-bottom: 24px; }
        label { display: block; margin-bottom: 4px; font-weight: bold; color: #2c3e50; font-size: 14px; }
        input[type="text"], input[type="date"], select {
            width: 100%; padding: 10px; margin-bottom: 16px;
            border: 1px solid #ccc; border-radius: 6px; font-size: 14px; box-sizing: border-box;
        }
        .btn-row { display: flex; gap: 12px; }
        button[type="submit"] { flex: 1; padding: 12px; background: #f39c12; color: white; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; }
        button[type="submit"]:hover { background: #d68910; }
        a.cancel { flex: 1; padding: 12px; background: #ecf0f1; color: #2c3e50; border-radius: 6px; font-size: 15px; text-align: center; text-decoration: none; }
        a.cancel:hover { background: #bdc3c7; }
    </style>
</head>
<body>
<nav>
    <h1>📅 UniPlanner</h1>
    <a href="<%= request.getContextPath() %>/logout">Log Out</a>
</nav>
<div class="container">
    <div class="card">
        <h2>Edit Task</h2>

        <form method="post" action="<%= request.getContextPath() %>/tasks">
            <input type="hidden" name="action" value="edit">
            <input type="hidden" name="id" value="<%= task.getId() %>">

            <label for="title">Task Title</label>
            <input type="text" id="title" name="title" value="<%= task.getTitle() %>" required>

            <label for="course">Course</label>
            <input type="text" id="course" name="course" value="<%= task.getCourse() %>" required>

            <label for="dueDate">Due Date</label>
            <input type="date" id="dueDate" name="dueDate" value="<%= task.getDueDate() %>" required>

            <label for="priority">Priority</label>
            <select id="priority" name="priority" required>
                <option value="High"   <%= "High".equals(task.getPriority())   ? "selected" : "" %>>High</option>
                <option value="Medium" <%= "Medium".equals(task.getPriority()) ? "selected" : "" %>>Medium</option>
                <option value="Low"    <%= "Low".equals(task.getPriority())    ? "selected" : "" %>>Low</option>
            </select>

            <label for="status">Status</label>
            <select id="status" name="status" required>
                <option value="To Do"       <%= "To Do".equals(task.getStatus())       ? "selected" : "" %>>To Do</option>
                <option value="In Progress" <%= "In Progress".equals(task.getStatus()) ? "selected" : "" %>>In Progress</option>
                <option value="Completed"   <%= "Completed".equals(task.getStatus())   ? "selected" : "" %>>Completed</option>
            </select>

            <div class="btn-row">
                <button type="submit">Save Changes</button>
                <a href="<%= request.getContextPath() %>/dashboard" class="cancel">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
