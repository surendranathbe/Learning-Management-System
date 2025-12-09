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

@WebServlet("/AddTaskServlet")
public class AddTaskServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:oracle:thin:@localhost:1521:xe";
    private static final String jdbcUser = "learning_management";
    private static final String jdbcPass = "learning_management";

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new ServletException("Oracle JDBC Driver not found", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String courseName = request.getParameter("courseName");
        String mentorName = request.getParameter("mentorName");
        String taskTitle = request.getParameter("taskTitle");
        String taskDesc = request.getParameter("taskDescription");
        String taskLink = request.getParameter("taskLink");
        String endDate = request.getParameter("deadline");

        if (taskLink == null || taskLink.trim().isEmpty()) {
            taskLink = "No Link Provided";
        }

        String sql = "INSERT INTO task_table (coursename, mentorname, tasktitle, taskdesc, tasklink, enddate) "
                + "VALUES (?, ?, ?, ?, ?, TO_DATE(?, 'YYYY-MM-DD'))";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, jdbcUser, jdbcPass);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, courseName);
            ps.setString(2, mentorName);
            ps.setString(3, taskTitle);
            ps.setString(4, taskDesc);
            ps.setString(5, taskLink);
            ps.setString(6, endDate);

            int rowsInserted = ps.executeUpdate();

            if (rowsInserted > 0) {
                RequestDispatcher dispatcher =
                    request.getRequestDispatcher("/HTML/student-pagecomponents/view_task.jsp");
                dispatcher.forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/HTML/mentor-pagecomponents/Addingtask.html?msg=fail");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/HTML/mentor-pagecomponents/Addingtask.html?msg=error");
        }
    }
}
