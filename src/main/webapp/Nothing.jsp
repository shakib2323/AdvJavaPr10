<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% 
        
               String pb=(String)request.getAttribute("msg");
               out.println(pb+"<br><br>");
               %>
               <a href="CustomerLogin.html">Back TO Login</a>
</body>
</html>