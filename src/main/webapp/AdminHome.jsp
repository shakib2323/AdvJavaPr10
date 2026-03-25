<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Home</title>

<style>
    :root{
        --primary: #075E54;
        --accent: #25D366;
        --bg: #e9f7f2;
        --card: #ffffff;
        --radius: 18px;
        --shadow: 0 8px 26px rgba(0,0,0,0.12);
        --muted: #446058;
    }

    *{margin:0;padding:0;box-sizing:border-box;}

    body{
        background: linear-gradient(180deg, var(--bg), #f6fbf9);
        font-family: "Segoe UI", Roboto, Arial, sans-serif;
        display:flex;
        justify-content:center;
        padding:25px;
    }

    .phone{
        width:380px;
        max-width:100%;
        background:var(--card);
        border-radius:22px;
        overflow:hidden;
        border:1px solid rgba(0,0,0,0.08);
        box-shadow:var(--shadow);
    }

    .topbar{
        background:linear-gradient(90deg, var(--primary), #096458);
        padding:18px;
        color:white;
        font-size:20px;
        font-weight:700;
        text-align:center;
        letter-spacing:0.3px;
    }

    .welcome-box{
        padding:20px 20px 5px;
        font-size:18px;
        color:#073b31;
        font-weight:600;
        text-align:center;
    }

    .menu{
        padding:20px;
        display:flex;
        flex-direction:column;
        gap:14px;
    }

    .menu a{
        text-decoration:none;
        padding:16px;
        background:white;
        border-radius:var(--radius);
        font-size:16px;
        font-weight:600;
        color:var(--primary);
        border:1px solid rgba(0,0,0,0.06);
        box-shadow:0 6px 16px rgba(0,0,0,0.06);
        transition:0.2s;
        display:flex;
        justify-content:space-between;
        align-items:center;
    }

    .menu a:hover{
        transform:translateY(-3px);
        box-shadow:0 10px 20px rgba(0,0,0,0.10);
    }

    .arrow{
        font-weight:bold;
        font-size:18px;
        color:var(--accent);
    }

    @media(max-width:420px){
        .phone{width:360px;}
    }
</style>
</head>
<body>

<div class="phone">

    <div class="topbar">Admin Dashboard</div>

    <%
        AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
    %>

    <div class="welcome-box">
        Welcome, <%= abean.getA_fname() %> 👋
    </div>

    <div class="menu">

        <a href="AddProduct.html">
            Add Product
            <span class="arrow">➜</span>
        </a>

        <a href="view1">
            View Products
            <span class="arrow">➜</span>
        </a>

        <a href="Logout">
            Logout
            <span class="arrow">➜</span>
        </a>

    </div>

</div>

</body>
</html>
