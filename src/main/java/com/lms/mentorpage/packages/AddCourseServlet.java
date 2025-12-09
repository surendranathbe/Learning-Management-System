package com.lms.mentorpage.packages;

import java.io.*;
import java.nio.file.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/AddCourseServlet")
@MultipartConfig // ✅ Enables multipart form (file upload)
public class AddCourseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // ✅ Get text input fields (multipart allows this)
            String courseName = request.getParameter("course_name");
            String description = request.getParameter("description");
            String mentorName = request.getParameter("name");
            String priceStr = request.getParameter("price");

            double price = 0;
            if (priceStr != null && !priceStr.isEmpty()) {
                price = Double.parseDouble(priceStr);
            } else {
                throw new IllegalArgumentException("Price is missing or invalid.");
            }

            // ✅ Get file parts
            Part thumbnailPart = request.getPart("thumbnail");
            Part mentorImagePart = request.getPart("mentor-image");

            // ✅ Ensure upload folder exists inside the webapp
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            // ✅ Clean file names (remove spaces)
            String thumbnailFileName = Paths.get(thumbnailPart.getSubmittedFileName())
                                            .getFileName().toString().replaceAll("\\s+", "_");
            String mentorImageFileName = Paths.get(mentorImagePart.getSubmittedFileName())
                                              .getFileName().toString().replaceAll("\\s+", "_");

            // ✅ Save files into /uploads folder in your webapp
            thumbnailPart.write(uploadPath + File.separator + thumbnailFileName);
            mentorImagePart.write(uploadPath + File.separator + mentorImageFileName);

            // ✅ Connect to database
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe",
                    "LEARNING_MANAGEMENT",
                    "learning_management"
            );

            // ✅ Insert into table (added THUMBNAIL and MENTORIMAGE columns)
            String sql = "INSERT INTO COURSE_TABLE (COURSENAME, DESCRIPTION, MENTORNAME, PRICE, THUMBNAIL, MENTORIMAGE) VALUES (?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, courseName);
            ps.setString(2, description);
            ps.setString(3, mentorName);
            ps.setDouble(4, price);
            ps.setString(5, thumbnailFileName);
            ps.setString(6, mentorImageFileName);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // ✅ Redirect back to course list
                response.sendRedirect(request.getContextPath() + "/HTML/student-pagecomponents/courses.jsp");
            } else {
                out.println("<h3 style='color:red;'>❌ Failed to add course.</h3>");
            }

        } catch (NumberFormatException e) {
            out.println("<h3 style='color:red;'>Invalid price entered.</h3>");
            e.printStackTrace(out);
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
            e.printStackTrace(out);
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace(out);
            }
        }
    }
}
