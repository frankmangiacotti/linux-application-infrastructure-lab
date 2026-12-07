<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*,java.util.Properties,java.io.FileInputStream" %>

<html>
<head>
    <title>Infrastructure Database</title>
</head>
<body>

<h1>Infrastructure Services</h1>

<%
try {
    Properties dbConfig = new Properties();

    try (FileInputStream file = new FileInputStream(
        "/etc/tomcat10/application-lab.properties")) {
        dbConfig.load(file);
    }

    Class.forName("com.mysql.cj.jdbc.Driver");

    try (
        Connection conn = DriverManager.getConnection(
            dbConfig.getProperty("db.url"),
            dbConfig.getProperty("db.user"),
            dbConfig.getProperty("db.password")
        );
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(
            "SELECT name, port, status FROM services"
        )
    ) {
%>

<h2>Database connection: Successful</h2>

<table border="1">
    <tr>
        <th>Service</th>
        <th>Port</th>
        <th>Status</th>
    </tr>

<% while (rs.next()) { %>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getInt("port") %></td>
        <td><%= rs.getString("status") %></td>
    </tr>
<% } %>

</table>

<%
    }
} catch (Exception e) {
    application.log("Database connection error", e);
    response.setStatus(500);
%>

<h2>Database connection failed</h2>

<%
}
%>

</body>
</html>
