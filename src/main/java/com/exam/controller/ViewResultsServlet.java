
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

import com.exam.util.DBConnection;

@WebServlet("/viewResults")
public class ViewResultsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> results = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT r.result_id, s.name, s.email, "
                    + "r.score, r.total_questions, r.submitted_at "
                    + "FROM results r "
                    + "JOIN student s ON r.student_id = s.student_id";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] result = {
                    rs.getString("result_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("score"),
                    rs.getString("total_questions"),
                    rs.getString("submitted_at")
                };

                results.add(result);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("results", results);

            request.getRequestDispatcher("viewResults.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading student results!");
        }
    }
}
