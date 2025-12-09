package com.lms.studentpage.packages;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitTestServlet")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10)   // 10 MB
public class SubmitTestServlet extends HttpServlet {

    // Simple POJO for MCQ/SHORT answers
    public static class Answer {
        private int questionId;
        private String answerText;

        public Answer(int questionId, String answerText) {
            this.questionId = questionId;
            this.answerText = answerText;
        }

        public int getQuestionId() { return questionId; }
        public String getAnswerText() { return answerText; }
    }

    // Simple POJO for CODE answers
    public static class CodeAnswer {
        private int questionId;
        private String codeType;
        private String typedCode;
        private String fileName;

        public CodeAnswer(int questionId, String codeType, String typedCode, String fileName) {
            this.questionId = questionId;
            this.codeType = codeType;
            this.typedCode = typedCode;
            this.fileName = fileName;
        }

        public int getQuestionId() { return questionId; }
        public String getCodeType() { return codeType; }
        public String getTypedCode() { return typedCode; }
        public String getFileName() { return fileName; }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentEmail = (String) request.getSession().getAttribute("email");
        String testTitle = request.getParameter("testTitle");

        if (studentEmail == null) {
            response.getWriter().print("Session expired! Please login again.");
            return;
        }

        Connection con = null;

        // Lists to hold answers for passing to JSP
        List<Answer> submittedAnswers = new ArrayList<>();
        List<CodeAnswer> submittedCodeAnswers = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE",
                    "learning_management",
                    "learning_management"
            );

            PreparedStatement getQs = con.prepareStatement(
                "SELECT question_id, question_type FROM questions WHERE test_name=?"
            );
            getQs.setString(1, testTitle);
            ResultSet rs = getQs.executeQuery();

            while (rs.next()) {
                int qid = rs.getInt("question_id");
                String qtype = rs.getString("question_type");

                if (qtype.equalsIgnoreCase("MCQ") || qtype.equalsIgnoreCase("SHORT")) {
                    String answer = request.getParameter("q" + qid);

                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO submitted_answers(answer_id, student_email, test_title, question_id, answer_text) " +
                        "VALUES (submitted_answers_seq.NEXTVAL, ?, ?, ?, ?)"
                    );

                    ps.setString(1, studentEmail);
                    ps.setString(2, testTitle);
                    ps.setInt(3, qid);
                    ps.setString(4, answer != null ? answer : "");
                    ps.executeUpdate();
                    ps.close();

                    submittedAnswers.add(new Answer(qid, answer != null ? answer : ""));
                } 
                else if (qtype.equalsIgnoreCase("CODE")) {
                    String codeType = request.getParameter("codeType_" + qid);
                    String typedCode = request.getParameter("typedCode_" + qid);
                    Part filePart = request.getPart("codeFile_" + qid);

                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO submitted_code(code_id, student_email, test_title, question_id, code_type, code_text, file_name, file_data) " +
                        "VALUES (submitted_code_seq.NEXTVAL, ?, ?, ?, ?, ?, ?, ?)"
                    );

                    ps.setString(1, studentEmail);
                    ps.setString(2, testTitle);
                    ps.setInt(3, qid);

                    if ("typed".equals(codeType)) {
                        ps.setString(4, "typed");
                        ps.setString(5, typedCode);
                        ps.setNull(6, Types.VARCHAR);
                        ps.setNull(7, Types.BLOB);

                        submittedCodeAnswers.add(new CodeAnswer(qid, "typed", typedCode, null));
                    } else {
                        ps.setString(4, "file");
                        ps.setNull(5, Types.CLOB);

                        if (filePart != null && filePart.getSize() > 0) {
                            ps.setString(6, filePart.getSubmittedFileName());

                            InputStream input = filePart.getInputStream();
                            int fileSize = input.available();

                            ps.setBinaryStream(7, input, fileSize);

                            submittedCodeAnswers.add(new CodeAnswer(qid, "file", null, filePart.getSubmittedFileName()));
                        } else {
                            ps.setNull(6, Types.VARCHAR);
                            ps.setNull(7, Types.BLOB);

                            submittedCodeAnswers.add(new CodeAnswer(qid, "file", null, null));
                        }
                    }
                    ps.executeUpdate();
                    ps.close();
                }
            }

            rs.close();
            getQs.close();

            // Pass the collected answers to JSP
            request.setAttribute("submittedAnswers", submittedAnswers);
            request.setAttribute("submittedCodeAnswers", submittedCodeAnswers);
            request.setAttribute("testTitle", testTitle);

            // Forward to the JSP page that will display these details
            RequestDispatcher rd = request.getRequestDispatcher("HTML/mentor-pagecomponents/view-test-answers.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }
}
