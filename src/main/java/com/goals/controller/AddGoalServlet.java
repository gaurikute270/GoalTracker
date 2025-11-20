package com.goals.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.goals.dao.GoalDAO;
import com.goals.model.Goal;

public class AddGoalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String status = req.getParameter("status");

        Goal g = new Goal();
        g.setTitle(title != null ? title.trim() : "");
        g.setDescription(description != null ? description.trim() : "");
        g.setStatus(status != null ? status : "Not Started");

        GoalDAO.addGoal(g);
        res.sendRedirect("ListGoalServlet");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.sendRedirect("add-goal.jsp");
    }
}
