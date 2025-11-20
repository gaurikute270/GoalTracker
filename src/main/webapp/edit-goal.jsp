<%@ page import="com.goals.dao.GoalDAO,com.goals.model.Goal" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Goal g = GoalDAO.getGoalById(id);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Goal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h2>✏️ Edit Goal</h2>
    <form action="UpdateGoalServlet" method="post" accept-charset="UTF-8">
        <input type="hidden" name="id" value="<%= g.getId() %>">

        <label>Title</label><br>
        <input type="text" name="title" value="<%= g.getTitle() %>" required maxlength="200"><br>

        <label>Description</label><br>
        <textarea name="description" rows="5" cols="50"><%= g.getDescription() != null ? g.getDescription() : "" %></textarea><br>

        <label>Status</label><br>
        <select name="status">
            <option value="Not Started" <%= "Not Started".equals(g.getStatus()) ? "selected" : "" %>>Not Started</option>
            <option value="In Progress" <%= "In Progress".equals(g.getStatus()) ? "selected" : "" %>>In Progress</option>
            <option value="Completed" <%= "Completed".equals(g.getStatus()) ? "selected" : "" %>>Completed</option>
        </select><br>

        <input type="submit" value="Update Goal" class="btn">
        <a href="ListGoalServlet" class="btn">Cancel</a>
    </form>
</div>
</body>
</html>
