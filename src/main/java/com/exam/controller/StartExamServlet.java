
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

@WebServlet("/startExam")
public class StartExamServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if(request.getSession().getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        List<String[]> questions = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT question_id, question_text, option_a, "
                    + "option_b, option_c, option_d FROM questions";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                String[] q = {
                    rs.getString("question_id"),
                    rs.getString("question_text"),
                    rs.getString("option_a"),
                    rs.getString("option_b"),
                    rs.getString("option_c"),
                    rs.getString("option_d")
                };

                questions.add(q);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("questions", questions);

            request.getRequestDispatcher("exam.jsp")
                   .forward(request, response);

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading exam questions!");
        }
    }
}
