package com.lms.studentpage.packages;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Enrollformservlet")
public class Enrollformservlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String selected_course = request.getParameter("courseName");
        String mentorname = request.getParameter("mentorName");
        String studentname = request.getParameter("studentName");
        String email = request.getParameter("email");
        String mobile_number = request.getParameter("phone");
        String payment = request.getParameter("payment");

        try (PrintWriter out = response.getWriter()) {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE",
                    "learning_management",
                    "learning_management")) {

                String sql = "INSERT INTO course_booking (selected_course, mentorname, student_name, email, moible_number, payment) VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement pstmt = con.prepareStatement(sql)) {
                    pstmt.setString(1, selected_course);
                    pstmt.setString(2, mentorname);
                    pstmt.setString(3, studentname);
                    pstmt.setString(4, email);
                    pstmt.setString(5, mobile_number);
                    pstmt.setString(6, payment);

                    int rows = pstmt.executeUpdate();

                    out.println("<!DOCTYPE html>");
                    out.println("<html lang='en'>");
                    out.println("<head>");
                    out.println("<meta charset='UTF-8'>");
                    out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
                    out.println("<title>Enrollment Status</title>");
                    out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css' rel='stylesheet'>");
                    out.println("</head>");
                    out.println("<body class='bg-light'>");

                    out.println("<div class='container mt-5'>");
                    if (rows > 0) {
                        out.println("<div class='alert alert-success text-center'>");
                        out.println("✅ Your course <strong>" + selected_course + "</strong> has been successfully booked!");
                        out.println("</div>");

                        // Correct View Material button URL with context path and folder
                        String viewMaterialUrl = request.getContextPath() + "/HTML/student-pagecomponents/course_materials.jsp?course="
                                + URLEncoder.encode(selected_course, "UTF-8")
                                + "&mentor=" + URLEncoder.encode(mentorname, "UTF-8");

                        out.println("<div class='text-center mt-4'>");
                        out.println("<a href='" + viewMaterialUrl + "' class='btn btn-danger'>View Material</a>");
                        out.println("</div>");

                    } else {
                        out.println("<div class='alert alert-danger text-center'>");
                        out.println("❌ Failed to book the course. Please try again.");
                        out.println("</div>");
                    }
                    out.println("</div>");

                    out.println("<script src='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js'></script>");
                    out.println("</body>");
                    out.println("</html>");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(response.getWriter());
        } catch (ClassNotFoundException e) {
            response.getWriter().println("Driver not found: " + e.getMessage());
        }
    }
}
