package com.spi.controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/nav")
public class NavServlet extends HttpServlet{
   protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException,ServletException{
	   String action = req.getParameter("action");
	   
	   if("login".equals(action)) {
	      RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/login.jsp");
	      rd.forward(req, res);
	   }
	   else if("register".equals(action)) {
		   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/register.jsp");
		   rd.forward(req, res);
	   }
	   else if("about".equals(action)) {
		   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/about.jsp");
		   rd.forward(req, res);
	   }
	   else if("contact".equals(action)) {
		   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/contact.jsp");
		   rd.forward(req, res);
	   }
   }
}
