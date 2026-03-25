package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/alog")
public class AdminLoginServlet extends HttpServlet
{
    @Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
    	   AdminLoginDAO dao = new AdminLoginDAO();
    	    AdminBean abean = dao.checkAdminLogin(req.getParameter("aname"), req.getParameter("pword"));

		if(abean==null)
		{
			
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
			
		}else {
			HttpSession session=req.getSession(true);
			session.setAttribute("AdminBean", abean);
			req.getRequestDispatcher("AdminHome.jsp").forward(req, res);
		}
    	
	}
}
