<%@ page import="java.sql.*" %>

<%
    String url = "jdbc:mysql://localhost:3306/student?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "Kiet@123";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Students List</title>
</head>
<body>

<h2>Students List</h2>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);

        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT * FROM students ORDER BY id DESC");
%>

<table border="1" cellpadding="7" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Section</th>
        <th>Branch</th>
        <th>CGPA</th>
        <th>Actions</th>
    </tr>

    <% while (rs.next()) { %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("section") %></td>
        <td><%= rs.getString("branch") %></td>
        <td><%= rs.getDouble("cgpa") %></td>

        <td>
            <a href="update.jsp?id=<%= rs.getInt("id") %>">Edit</a> |
            <a href="delete.jsp?id=<%= rs.getInt("id") %>"
               onclick="return confirm('Are you sure you want to delete this student?');">
               Delete
            </a>
        </td>
    </tr>
    <% } %>

</table>

<p><a href="index.jsp">Add New Student</a></p>

<%
    } catch (Exception e) {
%>
        <h3>Error: <%= e.getMessage() %></h3>
        <p><a href="index.jsp">Back</a></p>
<%
    } finally {
        try { if (rs != null) rs.close(); } catch(Exception ex) {}
        try { if (stmt != null) stmt.close(); } catch(Exception ex) {}
        try { if (conn != null) conn.close(); } catch(Exception ex) {}
    }
%>

</body>
</html>
