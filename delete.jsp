<%@ page import="java.sql.*" %>

<%
    String id = request.getParameter("id");
    String msg = "";

    String url = "jdbc:mysql://localhost:3306/student?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "Kiet@123";

    Connection conn = null;
    PreparedStatement pst = null;

    try {

        if (id == null || id.trim().equals("")) {
            msg = "Invalid student ID!";
        } else {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, dbUser, dbPass);

            String sql = "DELETE FROM students WHERE id=?";
            pst = conn.prepareStatement(sql);
            pst.setInt(1, Integer.parseInt(id));

            int c = pst.executeUpdate();
            msg = (c > 0) ? "Student deleted successfully." : "Delete failed.";
        }

    } catch (Exception e) {
        msg = "Error: " + e.getMessage();
    } finally {
        try { if (pst != null) pst.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student</title>
</head>
<body>

<h3><%= msg %></h3>

<p><a href="list.jsp">Back to List</a></p>

</body>
</html>
