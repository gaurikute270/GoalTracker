<%@ page import="java.util.*,com.goals.model.Goal" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    List<Goal> list = (List<Goal>) request.getAttribute("list");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Goals</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h2>📋 All Goals</h2>
    <a class="btn" href="add-goal.jsp">➕ Add New</a>
    <a class="btn" href="index.jsp">🏠 Home</a>

    <table class="goals-table">
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        <%
            if (list != null) {
                for (Goal g : list) {
        %>
        <tr>
            <td><%= g.getId() %></td>
            <td><%= g.getTitle() %></td>
            <td><%= g.getDescription() %></td>
            <td><%= g.getStatus() %></td>
            <td>
                <a href="edit-goal.jsp?id=<%= g.getId() %>">Edit</a> |
                <a href="DeleteGoalServlet?id=<%= g.getId() %>" onclick="return confirm('Delete this goal?');">Delete</a>
            </td>
        </tr>
        <%
                }
            }
        %>
    </table>
</div>
</body>
</html>
