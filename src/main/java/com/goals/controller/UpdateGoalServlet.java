package com.goals.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.goals.dao.GoalDAO;
import com.goals.model.Goal;

public class UpdateGoalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(req.getParameter("id"));
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String status = req.getParameter("status");

        Goal g = new Goal(id, title != null ? title.trim() : "", description != null ? description.trim() : "", status != null ? status : "Not Started");
        GoalDAO.updateGoal(g);
        res.sendRedirect("ListGoalServlet");
    }
}
