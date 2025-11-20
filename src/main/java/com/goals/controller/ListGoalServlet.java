package com.goals.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.goals.dao.GoalDAO;
import com.goals.model.Goal;

public class ListGoalServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        List<Goal> list = GoalDAO.getAllGoals();
        req.setAttribute("list", list);
        RequestDispatcher rd = req.getRequestDispatcher("list-goals.jsp");
        rd.forward(req, res);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doGet(req, res);
    }
}
