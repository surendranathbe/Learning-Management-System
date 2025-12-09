package com.lms.mentorpage.packages;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddMaterialServlet")
public class AddMaterialServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:oracle:thin:@localhost:1521:xe";
    private static final String JDBC_USER = "learning_management";
    private static final String JDBC_PASSWORD = "learning_management";

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");  // Load Oracle driver once
        } catch (ClassNotFoundException e) {
            throw new ServletException("Oracle JDBC Driver not found", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String mentorName = request.getParameter("mentorName");
        String courseName = request.getParameter("courseName");
        String materialTitle = request.getParameter("materialTitle");
        String materialDesc = request.getParameter("materialDesc");
        String materialLink = request.getParameter("materialLink");

        String insertSQL = "INSERT INTO material_table (mentorname, coursename, material_title, material_desc, material_link) " +
                           "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
             PreparedStatement ps = conn.prepareStatement(insertSQL)) {

            ps.setString(1, mentorName);
            ps.setString(2, courseName);
            ps.setString(3, materialTitle);
            ps.setString(4, materialDesc);
            // Handle optional materialLink: insert NULL if empty or null
            ps.setString(5, (materialLink == null || materialLink.isEmpty()) ? null : materialLink);

            int rowsInserted = ps.executeUpdate();

            if (rowsInserted > 0) {
                // Forward to the JSP that displays materials
                RequestDispatcher dispatcher = request.getRequestDispatcher("/HTML/student-pagecomponents/view_material.jsp");
                dispatcher.forward(request, response);
            } else {
                // Insert failed - redirect back with failure message
                response.sendRedirect(request.getContextPath() + "/HTML/mentor-pagecomponents/Addingmaterial.html?msg=fail");
            }

        } catch (Exception e) {
            e.printStackTrace();
            String errorMsg = e.getMessage() != null ? e.getMessage().replaceAll(" ", "%20") : "Unknown%20error";
            response.sendRedirect(request.getContextPath() + "/HTML/mentor-pagecomponents/Addingmaterial.html?msg=error&details=" + errorMsg);
        }
    }
}
