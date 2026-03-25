<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
       <center>
       <%
       CustomerBean cbean=(CustomerBean)session.getAttribute("CustomerBean");
       out.println("Welcome Mr "+cbean.getU_fname()+"<br><br>");
       %>
         <a href="view12">View Product</a><br><br>
         <a href="Logout">Logout</a><br><br>
         
</body>
</html>