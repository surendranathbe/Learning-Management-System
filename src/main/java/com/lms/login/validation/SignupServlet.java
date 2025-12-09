package com.lms.login.validation;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class SignupServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String uname = request.getParameter("uname");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        try {

            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE",
                    "learning_management",
                    "learning_management");

            PreparedStatement pstmt = con.prepareStatement(
                    "INSERT INTO user_login(username,email,password,role,status) VALUES (?,?,?,?,?)");

            pstmt.setString(1, uname);
            pstmt.setString(2, email);
            pstmt.setString(3, pass);
            pstmt.setString(4, role);
            pstmt.setString(5, "active"); // default account status

            pstmt.executeUpdate();

            out.println("<script>");
            out.println("alert('Signup Successful! Please Login Now');");
            out.println("window.location='HTML/Login.html';");
            out.println("</script>");

            con.close();

        } catch (Exception e) {
            out.println("<h3>Error : " + e.getMessage() + "</h3>");
        }
    }
}
