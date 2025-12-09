package com.lms.loginvalidation;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        try {

            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE",
                    "learning_management",
                    "learning_management"
            );

            String query = "SELECT role FROM user_login WHERE email = ? AND password = ? AND status='active'";

            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, email);
            pstmt.setString(2, pass);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                String role = rs.getString("role");

                HttpSession session = request.getSession();
                session.setAttribute("email", email);

                switch (role.toLowerCase()) {
                    case "admin":
                        response.sendRedirect("HTML/Admin.html?email=" + email);
                        break;

                    case "student":
                        response.sendRedirect("HTML/student.html?email=" + email);
                        break;

                    case "mentor":
                        response.sendRedirect("HTML/Mentor.html?email=" + email);
                        break;

                    default:
                        out.println("<script>alert('Unknown role.'); window.location='HTML/Login.html';</script>");
                }
            } else {
                out.println("<script>");
                out.println("alert('Invalid Email or Password');");
                out.println("window.location='HTML/Login.html';");
                out.println("</script>");
            }

            con.close();

        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
