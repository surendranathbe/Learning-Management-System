package com.lms.mentorpage.packages;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String JDBC_USER = "learning_management";
    private static final String JDBC_PASSWORD = "learning_management";

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new ServletException("Oracle JDBC Driver not found!", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String testName = request.getParameter("test_name");
        String questionType = request.getParameter("question_type");

        String questionText = null;
        String option1 = null, option2 = null, option3 = null, option4 = null;
        String correctAnswer = null;
        String codeLanguage = null;
        String expectedOutput = null;

        // -------------------------
        // MCQ Question
        // -------------------------
        if ("MCQ".equalsIgnoreCase(questionType)) {

            questionText = request.getParameter("question_mcq");
            option1 = request.getParameter("option1");
            option2 = request.getParameter("option2");
            option3 = request.getParameter("option3");
            option4 = request.getParameter("option4");
            correctAnswer = request.getParameter("correct_answer_mcq");

        }

        // -------------------------
        // Coding Question
        // -------------------------
        else if ("CODE".equalsIgnoreCase(questionType)) {

            questionText = request.getParameter("question_code");
            codeLanguage = request.getParameter("language");
            expectedOutput = request.getParameter("expected_output");

        }

        // -------------------------
        // Short Answer Question
        // -------------------------
        else if ("SHORT".equalsIgnoreCase(questionType)) {

            questionText = request.getParameter("question_short");
            correctAnswer = request.getParameter("correct_answer_short");

        }

        // -------------------------
        // Long Answer Question
        // -------------------------
        else if ("LONG".equalsIgnoreCase(questionType)) {

            questionText = request.getParameter("question_long");
            correctAnswer = request.getParameter("correct_answer_long");

        }

        // ------------------------------------
        // Insert into DATABASE
        // ------------------------------------
        String sql = "INSERT INTO questions "
                + "(question_id, test_name, question_type, question_text, "
                + "option1, option2, option3, option4, correct_answer, code_language, expected_output) "
                + "VALUES (questions_seq2.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, testName);
            ps.setString(2, questionType);
            ps.setString(3, questionText);
            ps.setString(4, option1);
            ps.setString(5, option2);
            ps.setString(6, option3);
            ps.setString(7, option4);
            ps.setString(8, correctAnswer);
            ps.setString(9, codeLanguage);
            ps.setString(10, expectedOutput);

            ps.executeUpdate();

            response.sendRedirect(request.getContextPath()
                    + "/HTML/mentor-pagecomponents/add-questions.html?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error adding question", e);
        }
    }
}
