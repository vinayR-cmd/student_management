<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    request.setCharacterEncoding("UTF-8");

    String name    = request.getParameter("name");
    String section = request.getParameter("section");
    String branch  = request.getParameter("branch");
    String cgpaStr = request.getParameter("cgpa");

    double cgpa = 0.0;
    if (cgpaStr != null && !cgpaStr.trim().isEmpty()) {
        try { 
            cgpa = Double.parseDouble(cgpaStr); 
        } catch (Exception e) {
            cgpa = 0.0;
        }
    }

    // Database Connection Info
    String url = "jdbc:mysql://localhost:3306/student?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "Kiet@123";

    Connection conn = null;
    PreparedStatement pst = null;
    String msg = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);

        String sql = "INSERT INTO students (name, section, branch, cgpa) VALUES (?, ?, ?, ?)";
        pst = conn.prepareStatement(sql);
        pst.setString(1, name);
        pst.setString(2, section);
        pst.setString(3, branch);
        pst.setDouble(4, cgpa);

        int rows = pst.executeUpdate();
        msg = (rows > 0) ? "Student added successfully." : "Insert failed.";

    } catch (Exception e) {
        msg = "Error: " + e.getMessage();
    } finally {
        try { if (pst != null) pst.close(); } catch(Exception ex) {}
        try { if (conn != null) conn.close(); } catch(Exception ex) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Insert Result</title>
</head>
<body>
    <h3><%= msg %></h3>

    <p><a href="index.jsp">Add another student</a></p>
    <p><a href="list.jsp">View all students</a></p>
</body>
</html>
