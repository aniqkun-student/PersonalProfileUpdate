<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>All Student Profiles</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            padding: 40px; 
            background-color: #f4f7f6; 
        }
        .container { 
            max-width: 1200px; 
            margin: auto; 
            background: white; 
            padding: 30px; 
            border-radius: 12px; 
            box-shadow: 0 4px 20px rgba(0,0,0,0.08); 
        }
        h2 { color: #2c3e50; margin-top: 0; }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
            background-color: #fff;
        }
        th, td { 
            padding: 15px; 
            border: 1px solid #eee; 
            text-align: left; 
            font-size: 0.95em;
            color: #333; 
        }
        th { 
            background-color: #00897b; 
            color: white; 
            text-transform: uppercase; 
            letter-spacing: 1px;
            font-weight: 600;
        }
        tr:nth-child(even) { background-color: #fafafa; }
        tr:hover { background-color: #f1f8f7; }
        
        .del-btn { 
            color: #d32f2f; 
            text-decoration: none; 
            font-weight: bold; 
        }
        .del-btn:hover { text-decoration: underline; }
        
        .header-box { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 20px; 
        }
        .add-btn { 
            background: #00897b; 
            color: white; 
            padding: 12px 24px; 
            text-decoration: none; 
            border-radius: 6px; 
            font-weight: 600;
            transition: background 0.3s;
        }
        .add-btn:hover { background: #00695c; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-box">
            <h2>Student Profile Management</h2>
            <a href="index.html" class="add-btn">+ Create New Profile</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Program</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    Statement st = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("org.apache.derby.jdbc.ClientDriver");
                        conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM profile");

                        while(rs.next()){
                %>
                <tr>
                    <td><%= rs.getString("studentID") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("program") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("hobbies") %></td>
                    <td><%= rs.getString("introduction") %></td> <td>
                        <a href="ProfileProcessor?action=delete&id=<%= rs.getString("studentID") %>" 
                           class="del-btn" 
                           onclick="return confirm('Are you sure you want to delete this profile?')">
                           Delete
                        </a>
                    </td>
                </tr>
                <%      } 
                    } catch(Exception e) { 
                        out.println("<tr><td colspan='7' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                    } finally {
                        if(rs != null) rs.close();
                        if(st != null) st.close();
                        if(conn != null) conn.close();
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>