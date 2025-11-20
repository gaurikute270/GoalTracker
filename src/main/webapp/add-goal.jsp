<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Goal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h2>➕ Add New Goal</h2>
    <form action="AddGoalServlet" method="post" accept-charset="UTF-8">
        <label>Title</label><br>
        <input type="text" name="title" required maxlength="200"><br>

        <label>Description</label><br>
        <textarea name="description" rows="5" cols="50"></textarea><br>

        <label>Status</label><br>
        <select name="status">
            <option>Not Started</option>
            <option>In Progress</option>
            <option>Completed</option>
        </select><br>

        <input type="submit" value="Add Goal" class="btn">
        <a href="ListGoalServlet" class="btn">Cancel</a>
    </form>
</div>
</body>
</html>
