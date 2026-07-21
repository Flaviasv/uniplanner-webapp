<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>UniPlanner - Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eeeeee;
        }
        .box {
            width: 300px;
            margin: 80px auto;
            background-color: white;
            border: 1px solid #999999;
            padding: 20px;
        }
        h2 {
            text-align: center;
        }
        label {
            font-weight: bold;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 6px;
            margin-top: 4px;
            margin-bottom: 12px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            width: 100%;
            padding: 8px;
            background-color: #336699;
            color: white;
            border: none;
        }
        .error {
            color: red;
            margin-bottom: 10px;
        }
        .msg {
            color: green;
            margin-bottom: 10px;
        }
        .link {
            text-align: center;
            margin-top: 12px;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>UniPlanner Login</h2>

        <%
            String registered = request.getParameter("registered");
            if (registered != null && registered.equals("true")) {
        %>
            <p class="msg">Account created. Please log in.</p>
        <% } %>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <p class="error"><%= error %></p>
        <% } %>

        <form action="login" method="post">
            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <input type="submit" value="Log In">
        </form>

        <div class="link">
            <a href="register.jsp">Register new account</a>
        </div>
    </div>
</body>
</html>
