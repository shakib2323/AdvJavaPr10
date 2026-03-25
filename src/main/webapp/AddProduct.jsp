<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Adding Product</title>
</head>
<body>
   <center>
   <h1>
   <%
   
   AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
   String data=(String)request.getAttribute("msg");
   out.println("Mr. "+abean.getA_fname()+" "+data+"<br><br>");
   %>
   <a href="view1">ViewProduct</a>
   <a href="logout.html">Logout</a>
   </h1>
   </body>
</html>