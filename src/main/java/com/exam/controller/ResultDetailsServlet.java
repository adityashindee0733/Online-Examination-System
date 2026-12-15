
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

@WebServlet("/resultDetails")
public class ResultDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");

        int resultId;

        try {
            resultId = Integer.parseInt(request.getParameter("resultId"));
        } catch (Exception e) {
            response.sendRedirect("myResults");
            return;
        }

        List<String[]> answers = new ArrayList<>();

        String sql =
            "SELECT q.question_id, q.question_text, " +
            "q.option_a, q.option_b, q.option_c, q.option_d, " +
            "sa.selected_option, q.correct_option, sa.is_correct " +
            "FROM student_answers sa " +
            "JOIN questions q ON sa.question_id = q.question_id " +
            "JOIN results r ON sa.result_id = r.result_id " +
            "WHERE sa.result_id = ? AND r.student_id = ? " +
            "ORDER BY q.question_id";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, resultId);
            ps.setInt(2, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] row = {
                    rs.getString("question_id"),
                    rs.getString("question_text"),
                    rs.getString("option_a"),
                    rs.getString("option_b"),
                    rs.getString("option_c"),
                    rs.getString("option_d"),
                    rs.getString("selected_option"),
                    rs.getString("correct_option"),
                    rs.getString("is_correct")
                };

                answers.add(row);
            }

            rs.close();

            request.setAttribute("answers", answers);
            request.setAttribute("resultId", resultId);

            request.getRequestDispatcher("resultDetails.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to load result details!");
        }
    }
}
