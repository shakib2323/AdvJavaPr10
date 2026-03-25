<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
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
          <h1>
          <%
               AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
               String pb=(String)request.getAttribute("msg");
               out.println("Hello "+abean.getA_fname()+"please edit<br><br>");
          
          %>
           <a href="AddProduct.html">Add Product</a><br><br>
         <a href="view1">View Product</a><br><br>
         <a href="Logout">Logout</a><br><br>
         
          </h1>
</body>
</html>