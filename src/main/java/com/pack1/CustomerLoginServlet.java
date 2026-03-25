package com.pack1;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/clog")
public class CustomerLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String uname = req.getParameter("cname");
        String pwd = req.getParameter("pword");

        CustomerLoginDAO dao = new CustomerLoginDAO();
        CustomerBean cbean = dao.checkCustomerLogin(uname, pwd);

        if (cbean == null) {
            req.setAttribute("msg", "Invalid username or password");
            req.getRequestDispatcher("Nothing.jsp").forward(req, res);
        } else {
            HttpSession session = req.getSession(true);
            session.setAttribute("CustomerBean", cbean); 
            req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
        }
    }
}


