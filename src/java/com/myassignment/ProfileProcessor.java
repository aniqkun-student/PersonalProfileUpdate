package com.myassignment;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileProcessor", urlPatterns = {"/ProfileProcessor"})
public class ProfileProcessor extends HttpServlet {

    // Java DB Connection Details
    private final String dbURL = "jdbc:derby://localhost:1527/student_profiles";
    private final String dbUser = "app";
    private final String dbPass = "app";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Create ProfileBean object guna input data (Requirement 4)
        ProfileBean profile = new ProfileBean();
        profile.setName(request.getParameter("name"));
        profile.setStudentID(request.getParameter("studentID"));
        profile.setProgram(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        // 2. Masukkan data dalam profiles table using JDBC (Requirement 4)
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
            String sql = "INSERT INTO profile (studentID, name, program, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 3. Bawak ke profile.jsp (Requirement 5)
        request.setAttribute("userProfile", profile);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
    
    // 4. Delete data dekat viewProfile.jsp (Requirement 6)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException{
        
        String action = request.getParameter("action");
        if ("delete".equals(action)){
                String id = request.getParameter("id");
                try{
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
                    PreparedStatement ps = conn.prepareStatement("DELETE FROM profile WHERE studentID = ?");
                    ps.setString(1, id);
                    ps.executeUpdate();
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
                
                response.sendRedirect("viewProfile.jsp");
        }
    }
}
