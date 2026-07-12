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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>UniPlanner - Add Task</title>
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
        .error { background: #fdecea; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 16px; font-size: 14px; }
        .btn-row { display: flex; gap: 12px; }
        button[type="submit"] { flex: 1; padding: 12px; background: #3498db; color: white; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; }
        button[type="submit"]:hover { background: #2980b9; }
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
        <h2>Add New Task</h2>

        <% String error = (String) request.getAttribute("error");
           if (error != null) { %>
        <div class="error"><%= error %></div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/tasks">
            <input type="hidden" name="action" value="add">

            <label for="title">Task Title</label>
            <input type="text" id="title" name="title" placeholder="e.g. Assignment 3" required>

            <label for="course">Course</label>
            <input type="text" id="course" name="course" placeholder="e.g. CST8288" required>

            <label for="dueDate">Due Date</label>
            <input type="date" id="dueDate" name="dueDate" required>

            <label for="priority">Priority</label>
            <select id="priority" name="priority" required>
                <option value="">-- Select --</option>
                <option value="High">High</option>
                <option value="Medium">Medium</option>
                <option value="Low">Low</option>
            </select>

            <label for="status">Status</label>
            <select id="status" name="status" required>
                <option value="To Do">To Do</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>

            <div class="btn-row">
                <button type="submit">Add Task</button>
                <a href="<%= request.getContextPath() %>/dashboard" class="cancel">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
