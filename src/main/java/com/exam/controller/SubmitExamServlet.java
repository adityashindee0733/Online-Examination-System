
package com.exam.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.exam.util.DBConnection;

@WebServlet("/submitExam")
public class SubmitExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if(request.getSession().getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = (Integer) request.getSession()
                .getAttribute("studentId");

        Connection con = null;

        try {
            con = DBConnection.getConnection();

            if(con == null) {
                response.getWriter().println("Database connection failed!");
                return;
            }

            con.setAutoCommit(false);

            String sql = "SELECT question_id, correct_option FROM questions";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            int score = 0;
            int total = 0;

            PreparedStatement answerPS = con.prepareStatement(
                "INSERT INTO student_answers "
                + "(result_id, question_id, selected_option, is_correct) "
                + "VALUES (?, ?, ?, ?)"
            );

            // First calculate the score
            while(rs.next()) {

                int questionId = rs.getInt("question_id");
                String correctOption = rs.getString("correct_option");

                String selectedOption =
                    request.getParameter("answer_" + questionId);

                total++;

                if(selectedOption != null &&
                   selectedOption.equalsIgnoreCase(correctOption)) {
                    score++;
                }
            }

            rs.close();
            ps.close();

            // Save result
            PreparedStatement resultPS = con.prepareStatement(
                "INSERT INTO results "
                + "(student_id, score, total_questions) VALUES (?, ?, ?)",
                PreparedStatement.RETURN_GENERATED_KEYS
            );

            resultPS.setInt(1, studentId);
            resultPS.setInt(2, score);
            resultPS.setInt(3, total);

            resultPS.executeUpdate();

            ResultSet generatedKeys = resultPS.getGeneratedKeys();

            int resultId = 0;

            if(generatedKeys.next()) {
                resultId = generatedKeys.getInt(1);
            }

            generatedKeys.close();
            resultPS.close();

            // Save individual answers
            PreparedStatement questionPS = con.prepareStatement(
                "SELECT question_id, correct_option FROM questions"
            );

            ResultSet questionRS = questionPS.executeQuery();

            while(questionRS.next()) {

                int questionId = questionRS.getInt("question_id");

                String correctOption =
                    questionRS.getString("correct_option");

                String selectedOption =
                    request.getParameter("answer_" + questionId);

                boolean isCorrect = selectedOption != null &&
                    selectedOption.equalsIgnoreCase(correctOption);

                answerPS.setInt(1, resultId);
                answerPS.setInt(2, questionId);
                answerPS.setString(3, selectedOption);
                answerPS.setBoolean(4, isCorrect);

                answerPS.executeUpdate();
            }

            questionRS.close();
            questionPS.close();
            answerPS.close();

            con.commit();

            response.sendRedirect("result.jsp?score=" + score
                    + "&total=" + total);

        } catch(Exception e) {

            try {
                if(con != null) {
                    con.rollback();
                }
            } catch(Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            response.getWriter().println("Error submitting exam!");

        } finally {

            try {
                if(con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        }
    }
}
