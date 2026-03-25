package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/reg")
public class CustomerRegisterServlet extends HttpServlet
{
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException 
    {
		CustomerBean cb=new CustomerBean();
		cb.setU_name(req.getParameter("uname"));
		cb.setU_password(req.getParameter("upwd"));
		cb.setU_fname(req.getParameter("fname"));
		cb.setU_lname(req.getParameter("lname"));
		cb.setU_addr(req.getParameter("uaddr"));
		cb.setU_mailid(req.getParameter("umid"));
		cb.setU_mobile(req.getParameter("umobile"));
		int rowCount=new CustomerRegisterDAO().registerCustomer(cb);
		if(rowCount>0)
		{
			req.setAttribute("msg", "Customer Registration successfully completed!!!");
			req.getRequestDispatcher("").forward(req, res);
		}else
		{
			throw new RuntimeException("Customer Register failed!!!");
		}
	}
}
