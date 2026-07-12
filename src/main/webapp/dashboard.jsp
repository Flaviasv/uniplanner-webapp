<%@ page import="uniplanner.User, uniplanner.Task, java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>UniPlanner - Dashboard</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }

        /* ── Top nav ── */
        nav {
            background: #2c3e50;
            color: white;
            padding: 14px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        nav h1 { font-size: 20px; }
        nav span { font-size: 14px; opacity: 0.8; }
        nav a { color: #e74c3c; text-decoration: none; font-size: 14px; margin-left: 20px; }
        nav a:hover { text-decoration: underline; }

        /* ── Layout ── */
        .container { max-width: 1100px; margin: 24px auto; padding: 0 16px; }
        .add-btn {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            margin-bottom: 24px;
        }
        .add-btn:hover { background: #2980b9; }

        /* ── Section headers ── */
        h2 { color: #2c3e50; margin-bottom: 16px; font-size: 18px; }

        /* ── Kanban board ── */
        .kanban { display: flex; gap: 16px; margin-bottom: 40px; }
        .kanban-col {
            flex: 1;
            background: white;
            border-radius: 10px;
            padding: 16px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.08);
        }
        .kanban-col h3 {
            font-size: 15px;
            padding: 8px 12px;
            border-radius: 6px;
            margin-bottom: 12px;
            text-align: center;
        }
        .col-todo h3    { background: #fdecea; color: #c0392b; }
        .col-inprog h3  { background: #fef9e7; color: #d4ac0d; }
        .col-done h3    { background: #eafaf1; color: #1e8449; }

        /* ── Task cards ── */
        .task-card {
            background: #f9f9f9;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 10px;
            border-left: 4px solid #ccc;
        }
        .task-card.priority-High   { border-left-color: #e74c3c; }
        .task-card.priority-Medium { border-left-color: #f39c12; }
        .task-card.priority-Low    { border-left-color: #2ecc71; }

        .task-card .title { font-weight: bold; font-size: 14px; color: #2c3e50; margin-bottom: 4px; }
        .task-card .meta  { font-size: 12px; color: #7f8c8d; margin-bottom: 8px; }
        .task-card .actions { display: flex; gap: 6px; flex-wrap: wrap; }
        .task-card .actions a,
        .task-card .actions button {
            font-size: 12px;
            padding: 4px 8px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-edit   { background: #3498db; color: white; }
        .btn-delete { background: #e74c3c; color: white; }
        .btn-status { background: #2ecc71; color: white; }
        .btn-edit:hover   { background: #2980b9; }
        .btn-delete:hover { background: #c0392b; }
        .btn-status:hover { background: #27ae60; }

        /* ── Calendar ── */
        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 8px;
            margin-bottom: 40px;
        }
        .calendar-header {
            text-align: center;
            font-weight: bold;
            font-size: 13px;
            color: #7f8c8d;
            padding: 6px 0;
        }
        .calendar-day {
            background: white;
            border-radius: 8px;
            padding: 8px;
            min-height: 80px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.06);
        }
        .calendar-day .day-num { font-size: 13px; font-weight: bold; color: #2c3e50; margin-bottom: 4px; }
        .calendar-day.today { border: 2px solid #3498db; }
        .calendar-day.empty { background: transparent; box-shadow: none; }

        .cal-task {
            font-size: 11px;
            padding: 2px 5px;
            border-radius: 4px;
            margin-bottom: 2px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .cal-task.status-To-Do       { background: #fdecea; color: #c0392b; }
        .cal-task.status-In-Progress { background: #fef9e7; color: #d4ac0d; }
        .cal-task.status-Completed   { background: #eafaf1; color: #1e8449; }

        .empty-msg { color: #bdc3c7; font-size: 13px; text-align: center; padding: 20px 0; }
    </style>
</head>
<body>

<nav>
    <h1>📅 UniPlanner</h1>
    <div>
        <span>Welcome, <%= user.getUsername() %></span>
        <a href="<%= request.getContextPath() %>/logout">Log Out</a>
    </div>
</nav>

<div class="container">

    <a href="<%= request.getContextPath() %>/tasks?action=add" class="add-btn">+ Add Task</a>

    <!-- ══ KANBAN BOARD ══ -->
    <h2>Progress Board</h2>
    <div class="kanban">

        <!-- To Do column -->
        <div class="kanban-col col-todo">
            <h3>🔴 To Do</h3>
            <%
                boolean hasTodo = false;
                for (Task t : tasks) {
                    if ("To Do".equals(t.getStatus())) {
                        hasTodo = true;
            %>
            <div class="task-card priority-<%= t.getPriority() %>">
                <div class="title"><%= t.getTitle() %></div>
                <div class="meta"><%= t.getCourse() %> · Due <%= t.getDueDate() %> · <%= t.getPriority() %></div>
                <div class="actions">
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>" class="btn-edit">Edit</a>
                    <!-- Move to In Progress -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="In Progress">
                        <button type="submit" class="btn-status">→ In Progress</button>
                    </form>
                    <!-- Delete -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline"
                          onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <button type="submit" class="btn-delete">Delete</button>
                    </form>
                </div>
            </div>
            <% } } %>
            <% if (!hasTodo) { %><div class="empty-msg">No tasks here</div><% } %>
        </div>

        <!-- In Progress column -->
        <div class="kanban-col col-inprog">
            <h3>🟡 In Progress</h3>
            <%
                boolean hasInProg = false;
                for (Task t : tasks) {
                    if ("In Progress".equals(t.getStatus())) {
                        hasInProg = true;
            %>
            <div class="task-card priority-<%= t.getPriority() %>">
                <div class="title"><%= t.getTitle() %></div>
                <div class="meta"><%= t.getCourse() %> · Due <%= t.getDueDate() %> · <%= t.getPriority() %></div>
                <div class="actions">
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>" class="btn-edit">Edit</a>
                    <!-- Move to Completed -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="Completed">
                        <button type="submit" class="btn-status">→ Completed</button>
                    </form>
                    <!-- Move back to To Do -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="To Do">
                        <button type="submit" style="background:#95a5a6;color:white;font-size:12px;padding:4px 8px;border-radius:4px;border:none;cursor:pointer;">← To Do</button>
                    </form>
                    <!-- Delete -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline"
                          onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <button type="submit" class="btn-delete">Delete</button>
                    </form>
                </div>
            </div>
            <% } } %>
            <% if (!hasInProg) { %><div class="empty-msg">No tasks here</div><% } %>
        </div>

        <!-- Completed column -->
        <div class="kanban-col col-done">
            <h3>🟢 Completed</h3>
            <%
                boolean hasDone = false;
                for (Task t : tasks) {
                    if ("Completed".equals(t.getStatus())) {
                        hasDone = true;
            %>
            <div class="task-card priority-<%= t.getPriority() %>">
                <div class="title"><%= t.getTitle() %></div>
                <div class="meta"><%= t.getCourse() %> · Due <%= t.getDueDate() %> · <%= t.getPriority() %></div>
                <div class="actions">
                    <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= t.getId() %>" class="btn-edit">Edit</a>
                    <!-- Move back to In Progress -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <input type="hidden" name="status" value="In Progress">
                        <button type="submit" style="background:#95a5a6;color:white;font-size:12px;padding:4px 8px;border-radius:4px;border:none;cursor:pointer;">← In Progress</button>
                    </form>
                    <!-- Delete -->
                    <form method="post" action="<%= request.getContextPath() %>/tasks" style="display:inline"
                          onsubmit="return confirm('Delete this task?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= t.getId() %>">
                        <button type="submit" class="btn-delete">Delete</button>
                    </form>
                </div>
            </div>
            <% } } %>
            <% if (!hasDone) { %><div class="empty-msg">No tasks here</div><% } %>
        </div>

    </div>

    <!-- ══ CALENDAR VIEW ══ -->
    <h2>Calendar View</h2>
    <%
        // Build a calendar for the current month
        java.time.LocalDate today = java.time.LocalDate.now();
        java.time.LocalDate firstOfMonth = today.withDayOfMonth(1);
        int daysInMonth = today.lengthOfMonth();
        int startDayOfWeek = firstOfMonth.getDayOfWeek().getValue() % 7; // 0=Sun, 1=Mon...
    %>
    <p style="font-size:14px;color:#7f8c8d;margin-bottom:12px;">
        <%= today.getMonth().getDisplayName(java.time.format.TextStyle.FULL, java.util.Locale.ENGLISH) %>
        <%= today.getYear() %>
    </p>
    <div class="calendar-grid">
        <!-- Day headers -->
        <div class="calendar-header">Sun</div>
        <div class="calendar-header">Mon</div>
        <div class="calendar-header">Tue</div>
        <div class="calendar-header">Wed</div>
        <div class="calendar-header">Thu</div>
        <div class="calendar-header">Fri</div>
        <div class="calendar-header">Sat</div>

        <!-- Empty cells before day 1 -->
        <% for (int i = 0; i < startDayOfWeek; i++) { %>
        <div class="calendar-day empty"></div>
        <% } %>

        <!-- Day cells -->
        <% for (int day = 1; day <= daysInMonth; day++) {
            java.time.LocalDate cellDate = firstOfMonth.withDayOfMonth(day);
            boolean isToday = cellDate.equals(today);
        %>
        <div class="calendar-day <%= isToday ? "today" : "" %>">
            <div class="day-num"><%= day %></div>
            <%
                for (Task t : tasks) {
                    if (t.getDueDate() != null && t.getDueDate().equals(cellDate)) {
                        String statusClass = t.getStatus().replace(" ", "-");
            %>
            <div class="cal-task status-<%= statusClass %>" title="<%= t.getTitle() %> (<%= t.getCourse() %>)">
                <%= t.getTitle() %>
            </div>
            <% } } %>
        </div>
        <% } %>
    </div>

</div>
</body>
</html>
