package com.exam.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.exam.util.DBConnection;

@WebServlet("/myResults")
public class MyResultsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");

        List<String[]> results = new ArrayList<>();

        String sql = "SELECT result_id, score, total_questions, submitted_at "
                   + "FROM results WHERE student_id=? "
                   + "ORDER BY submitted_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] row = {
                    rs.getString("result_id"),
                    rs.getString("score"),
                    rs.getString("total_questions"),
                    rs.getString("submitted_at")
                };

                results.add(row);
            }

            rs.close();

            request.setAttribute("results", results);

            request.getRequestDispatcher("myResults.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to load results!");
        }
    }
}