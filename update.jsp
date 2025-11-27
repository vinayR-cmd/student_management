<%@ page import="java.sql.*" %>

<%
    String url = "jdbc:mysql://localhost:3306/student?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "Kiet@123";

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    String id = request.getParameter("id");
    String msg = "";

    // Student fields
    String name = "";
    String section = "";
    String branch = "";
    double cgpa = 0.0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);

        // -------------------------------
        // If form is submitted (POST)
        // -------------------------------
        if ("POST".equalsIgnoreCase(request.getMethod())) {

            String newName = request.getParameter("name");
            String newSection = request.getParameter("section");
            String newBranch = request.getParameter("branch");
            double newCgpa = Double.parseDouble(request.getParameter("cgpa"));

            String sqlUpdate = "UPDATE students SET name=?, section=?, branch=?, cgpa=? WHERE id=?";
            pst = conn.prepareStatement(sqlUpdate);
            pst.setString(1, newName);
            pst.setString(2, newSection);
            pst.setString(3, newBranch);
            pst.setDouble(4, newCgpa);
            pst.setInt(5, Integer.parseInt(id));

            int row = pst.executeUpdate();
            msg = (row > 0) ? "Student updated successfully!" : "Update failed.";

            pst.close();
        }

        // -------------------------------
        // Load existing student data
        // -------------------------------
        String sqlSelect = "SELECT * FROM students WHERE id=?";
        pst = conn.prepareStatement(sqlSelect);
        pst.setInt(1, Integer.parseInt(id));
        rs = pst.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            section = rs.getString("section");
            branch = rs.getString("branch");
            cgpa = rs.getDouble("cgpa");
        }

    } catch (Exception e) {
        msg = "Error: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
</head>
<body>

<h2>Update Student</h2>

<p style="color: green;"><%= msg %></p>

<form method="post" action="update.jsp?id=<%= id %>">

    <label>Name:</label><br>
    <input type="text" name="name" value="<%= name %>" required><br><br>

    <label>Section:</label><br>
    <input type="text" name="section" value="<%= section %>" required><br><br>

    <label>Branch:</label><br>
    <input type="text" name="branch" value="<%= branch %>" required><br><br>

    <label>CGPA:</label><br>
    <input type="number" step="0.01" name="cgpa" value="<%= cgpa %>" required><br><br>

    <input type="submit" value="Update">
</form>

<p><a href="list.jsp">Back to List</a></p>

</body>
</html>

<%
    try { if (rs != null) rs.close(); } catch(Exception ex) {}
    try { if (pst != null) pst.close(); } catch(Exception ex) {}
    try { if (conn != null) conn.close(); } catch(Exception ex) {}
%>
