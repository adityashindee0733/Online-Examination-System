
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
import javax.servlet.http.HttpSession;

import com.exam.util.DBConnection;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        System.out.println("Username entered: [" + username + "]");
        System.out.println("Password received: " +
                (password == null ? "null" : "length=" + password.length()));

        try {
            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Connection is NULL!");
                response.sendRedirect("adminLogin.jsp?error=1");
                return;
            }

            String sql = "SELECT * FROM admin WHERE username=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                System.out.println("Admin Login Successful!");

                HttpSession session = request.getSession();
                session.setAttribute("admin", username);

                response.sendRedirect("adminDashboard.jsp");

            } else {

                System.out.println("Invalid Admin Credentials!");

                response.sendRedirect("adminLogin.jsp?error=1");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("Admin Login Error!");
            e.printStackTrace();

            response.sendRedirect("adminLogin.jsp?error=1");
        }
    }
}
