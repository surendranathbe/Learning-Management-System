package com.lms.studentpage.packages;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;

public class ViewCoursesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<Course> list = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe",
                    "learning_management",
                    "learning_management");

            PreparedStatement ps = con.prepareStatement("SELECT coursename, description, MENTORNAME, price, thumbnail, mentorimage FROM course_table");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Course c = new Course();
                c.setCourseName(rs.getString("coursename"));
                c.setDescription(rs.getString("description"));
                c.setMentorName(rs.getString("MENTORNAME"));
                c.setPrice(rs.getDouble("price"));
                c.setThumbnail(rs.getString("thumbnail"));
                c.setMentorImage(rs.getString("mentorimage"));
                list.add(c);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("courselist", list);

            RequestDispatcher rd = request.getRequestDispatcher("/HTML/student-pagecomponents/courses.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
