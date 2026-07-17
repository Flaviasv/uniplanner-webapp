<%@ page import="uniplanner.User, uniplanner.Task, java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>
<!DOCTYPE html>
<html>
<head>
    <title>UniPlanner - Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eeeeee;
            margin: 0;
        }
        .topbar {
            background-color: #336699;
            color: white;
            padding: 10px 20px;
        }
        .topbar a {
            color: white;
            float: right;
        }
        .content {
            padding: 20px;
        }
        .addlink {
            display: inline-block;
            margin-bottom: 20px;
            background-color: #336699;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
        }
        .board {
            width: 100%;
        }
        .board td {
            width: 33%;
            vertical-align: top;
            border: 1px solid #999999;
            background-color: white;
            padding: 10px;
        }
        .colhead {
            font-weight: bold;
            margin-bottom: 10px;
        }
        .task {
            border: 1px solid #cccccc;
            padding: 8px;
            margin-bottom: 8px;
        }
        .task .name {
            font-weight: bold;
        }
        .task .info {
            font-size: 13px;
            color: #555555;
        }
        .high { color: red; }
        .medium { color: orange; }
        .low { color: green; }

        table.calendar {
            border-collapse: collapse;
            width: 100%;
            background-color: white;
        }
        table.calendar th, table.calendar td {
            border: 1px solid #999999;
            width: 14%;
            height: 70px;
            vertical-align: top;
            padding: 4px;
        }
        table.calendar th {
            background-color: #dddddd;
        }
        .today {
            background-color: #ffffcc;
        }
        .caltask {
            font-size: 11px;
        }
        form.inline {
            display: inline;
        }
    </style>
</head>
<body>

<div class="topbar">
    UniPlanner - Welcome <%= user.getUsername() %>
    <a href="<%= request.getContextPath() %>/logout">Log Out</a>
</div>

<div class="content">

    <a class="addlink" href="<%= request.getContextPath() %>/tasks?action=add">Add Task</a>

    <h3>Task Board</h3>
    <table class="board">
        <tr>
            <td>
                <div class="colhead">To Do</div>
                <%
                    for (Task t : tasks) {
                        if (t.getStatus().equals("To Do")) {
                %>
                <div class="task">
                    <div class="name"><%= t.getTitle() %></div>
                    <div class="info">
                       	 <%= t.getCourse() %> - Due <%= t.getDueDate() %> -
                        <span class="<%= t.getPriority().toLowerCase() %>"><%= t.getPriority() %></span>
                    </div>
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>">Edit</a>
                 <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="In Progress">
                        	<input type="submit" value="Move to In Progress">
                </form>
                    <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks" onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="submit" value="Delete">
                    </form>
              </div>
                <% } } %>
            </td>
            <td>
                <div class="colhead">In Progress</div>
                <%
                    for (Task t : tasks) {
                        if (t.getStatus().equals("In Progress")) {
                %>
                <div class="task">
                    <div class="name"><%= t.getTitle() %></div>
                    	<div class="info">
                        	<%= t.getCourse() %> - Due <%= t.getDueDate() %> -
                        <span class="<%= t.getPriority().toLowerCase() %>"><%= t.getPriority() %></span>
                    </div>
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>">Edit</a>
                 <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="Completed">
                      <input type="submit" value="Move to Completed">
                    </form>
                    <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="To Do">
                        <input type="submit" value="Move to To Do">
                 </form>
                    <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks" onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        	<input type="submit" value="Delete">
                    </form>
                </div>
                <% } } %>
            </td>
            <td>
                <div class="colhead">Completed</div>
                <%
                    for (Task t : tasks) {
                        if (t.getStatus().equals("Completed")) {
                %>
                <div class="task">
                    <div class="name"><%= t.getTitle() %></div>
                    <div class="info">
                        <%= t.getCourse() %> - Due <%= t.getDueDate() %> -
                        <span class="<%= t.getPriority().toLowerCase() %>"><%= t.getPriority() %></span>
                 </div>
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>">Edit</a>
                <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="In Progress">
                        	<input type="submit" value="Move to In Progress">
                    </form>
                    <form class="inline" method="post" action="<%= request.getContextPath() %>/tasks" onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="submit" value="Delete">
                  </form>
                </div>
                <% } } %>
            </td>
        </tr>
    </table>

    <h3>Calendar</h3>
    <%
        java.time.LocalDate today = java.time.LocalDate.now();
        java.time.LocalDate firstOfMonth = today.withDayOfMonth(1);
        int daysInMonth = today.lengthOfMonth();
        int startDay = firstOfMonth.getDayOfWeek().getValue() % 7;
    %>
    <p><%= today.getMonth() %> <%= today.getYear() %></p>
    <table class="calendar">
        <tr>
            <th>Sun</th>
            <th>Mon</th>
            <th>Tue</th>
            <th>Wed</th>
            <th>Thu</th>
            <th>Fri</th>
            <th>Sat</th>
        </tr>
        <tr>
        <%
            int cellCount = 0;
            for (int i = 0; i < startDay; i++) {
                out.println("<td></td>");
                cellCount++;
            }
            for (int day = 1; day <= daysInMonth; day++) {
                java.time.LocalDate cellDate = firstOfMonth.withDayOfMonth(day);
                boolean isToday = cellDate.equals(today);
                if (isToday) {
                    out.println("<td class='today'>");
                } else {
                    out.println("<td>");
                }
                out.println(day);
                for (Task t : tasks) {
                    if (t.getDueDate() != null && t.getDueDate().equals(cellDate)) {
                        out.println("<div class='caltask'>" + t.getTitle() + "</div>");
                    }
                }
                out.println("</td>");
                cellCount++;
                if (cellCount % 7 == 0) {
                    out.println("</tr><tr>");
                }
            }
        %>
        </tr>
    </table>

</div>
</body>
</html>