<%@page import="com.pack1.CustomerBean"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.pack1.ProductBean" %>
<%@ page import="com.pack1.AdminBean" %>
<%@ page contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Admin — Product Management</title>
  <style>
    :root{
      --primary:#075E54;
      --accent:#25D366;
      --bg:#eaf7f1;
      --card:#ffffff;
      --muted:#576a62;
      --shadow:0 10px 30px rgba(2,30,20,0.08);
      --radius:14px;
    }
    *{box-sizing:border-box;margin:0;padding:0}
    body{
      font-family: "Segoe UI", Arial, sans-serif;
      background: linear-gradient(180deg,var(--bg), #f6fbf9 60%);
      color:#08322a;
      padding:18px;
      display:flex;
      justify-content:center;
    }

    .phone{
      width:380px;
      max-width:100%;
      background:var(--card);
      border-radius:20px;
      box-shadow:var(--shadow);
      overflow:hidden;
      border:1px solid rgba(3,14,8,0.04);
    }

    .topbar{
      background: linear-gradient(90deg,var(--primary), #0a7a6b);
      color:white;
      padding:12px 16px;
      display:flex;
      align-items:center;
      gap:12px;
    }
    .avatar{width:44px;height:44px;border-radius:10px;background:rgba(255,255,255,0.12);display:flex;align-items:center;justify-content:center;font-weight:700}
    .title{font-weight:700;font-size:16px}
    .subtitle{font-size:12px;opacity:0.95}

    .content{padding:14px 14px 22px 14px}

    .welcome{
      font-size:15px;color:#073b31;font-weight:700;margin-bottom:10px;
    }
    .hint{color:var(--muted);font-size:13px;margin-bottom:12px}

    .table-wrap{
      background:linear-gradient(180deg,#fff,#fbfffc);
      border-radius:12px;
      padding:8px;
      border:1px solid rgba(3,14,8,0.04);
      box-shadow: 0 6px 18px rgba(3,18,12,0.04);
      overflow:auto;
    }

    table{
      width:100%;
      border-collapse:collapse;
      min-width:720px;
      font-size:14px;
    }
    thead th{
      text-align:left;
      padding:10px 12px;
      color:#0b3b32;
      font-weight:700;
      font-size:13px;
      border-bottom:2px solid rgba(3,14,8,0.04);
    }
    tbody td{
      padding:10px 12px;
      border-bottom:1px solid rgba(3,14,8,0.03);
      vertical-align:middle;
      color:#233b33;
    }
    tbody tr:hover td{ background: rgba(7,94,84,0.03); }

    .muted{ color:var(--muted); font-size:13px; }

    /* action buttons */
    .btn{
      display:inline-block;padding:6px 10px;border-radius:999px;text-decoration:none;font-weight:700;font-size:13px;border:1px solid transparent;
    }
    .btn.edit{
      color:var(--primary);
      background:rgba(7,94,84,0.06);
      border-color:rgba(7,94,84,0.08);
    }
    .btn.delete{
      color:#b02a2a;
      background:rgba(176,42,42,0.06);
      border-color:rgba(176,42,42,0.08);
    }

    .controls{
      display:flex;gap:8px;align-items:center;
    }

    .empty{
      text-align:center;padding:26px 12px;color:var(--muted);font-size:14px;
    }

    .top-actions{display:flex;gap:10px;margin-bottom:12px}
    .top-actions a{
      text-decoration:none;padding:10px 12px;border-radius:12px;background:linear-gradient(90deg,var(--accent), #12a24f);color:#fff;font-weight:700;font-size:13px;
      box-shadow:0 8px 18px rgba(18,160,74,0.16);
    }

    @media(max-width:420px){
      .phone{width:360px}
      thead th{font-size:12px;padding:8px}
      tbody td{padding:8px;font-size:13px}
      table{min-width:640px}
    }
  </style>
</head>
<body>
  <div class="phone" role="application" aria-label="Admin product dashboard">
    <div class="topbar">
      <div class="avatar">AD</div>
      <div>
        <div class="title">Admin Panel</div>
        <div class="subtitle">Manage Products</div>
      </div>
    </div>

    <div class="content">
      <%
        CustomerBean abean = (CustomerBean) session.getAttribute("CustomerBean");
        if (abean == null) {
          // not logged in
      %>
        <div class="welcome">Not logged in</div>
        <div class="empty">Please <a href="AdminLogin.html">login as admin</a> to manage products.</div>
      <%
        } else {
          ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");
      %>

      <div class="welcome">Welcome, <%= abean.getU_fname() %></div>

      <div class="top-actions">
        <a href="AddProduct.html">Add Product</a>
        <a href="view1">Refresh</a>
      </div>

      <div class="hint">Below are your products. Use <strong>Edit</strong> to modify and <strong>Delete</strong> to remove.</div>

      <div class="table-wrap" role="region" aria-label="Products table">
        <%
          if (al == null || al.isEmpty()) {
        %>
          <div class="empty">Product Inventory is empty :(</div>
        <%
          } else {
        %>
          <table>
            <thead>
              <tr>
                <th>Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Edit</th>
                <th>Delete</th>
              </tr>
            </thead>
            <tbody>
            <%
              for (ProductBean pb : al) {
            %>
              <tr>
                <td><%= pb.getP_code() %></td>
                <td><%= pb.getP_name() %></td>
                <td class="muted"><%= pb.getP_company() %></td>
                <td>₹ <%= pb.getP_price() %></td>
                <td><%= pb.getP_qty() %></td>
                <td>
                  <div class="controls">
                    <a class="btn edit" href="edit?pcode=<%= pb.getP_code() %>">Edit</a>
                  </div>
                </td>
                <td>
                  <div class="controls">
                    <a class="btn delete" href="delete?pcode=<%= pb.getP_code() %>" onclick="return confirm('Delete product <%= pb.getP_name() %>?');">Delete</a>
                  </div>
                </td>
              </tr>
            <%
              }
            %>
            </tbody>
          </table>
        <%
          }
        %>
      </div>

      <div style="margin-top:14px;text-align:center;color:var(--muted);font-size:13px;">
        Tip: click <strong>Add Product</strong> to add new items.
      </div>

      <%
        } // end else admin logged
      %>
    </div>
  </div>
</body>
</html>
