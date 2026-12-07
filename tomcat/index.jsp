<%@ page contentType="text/html;charset=UTF-8" %>
<html>
	<head>
		    <title>Application System Lab</title>
	</head>
	<body>
		    <h1>Tomcat Application Lab</h1>
		        <h2>Java Application - Operational</h2>

			    <p>Server time: <%= new java.util.Date() %></p>

			        <p>Java version: <%= System.getProperty("java.version") %></p>

				    <p>Operating system: <%= System.getProperty("os.name") %></p>
	</body>
</html>
