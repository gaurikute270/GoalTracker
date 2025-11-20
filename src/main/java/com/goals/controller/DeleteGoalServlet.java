package com.goals.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.goals.dao.GoalDAO;

public class DeleteGoalServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        GoalDAO.deleteGoal(id);
        res.sendRedirect("ListGoalServlet");
    }
}
