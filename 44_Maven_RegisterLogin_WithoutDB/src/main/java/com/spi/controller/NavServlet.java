package com.spi.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/nav")
public class NavServlet extends HttpServlet {
   protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException,ServletException{
	   String action = req.getParameter("action");
	   
	   if("login".equals(action)) {
		   req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
	   }
	   else if("register".equals(action)) {
		   req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, res);
	   }
	   else if("about".equals(action)) {
		   req.getRequestDispatcher("/WEB-INF/views/about.jsp").forward(req, res);
	   }
	   else if("contact".equals(action)) {
		   req.getRequestDispatcher("/WEB-INF/views/contact.jsp").forward(req, res);
	   }
	   else if("profile".equals(action)) {
		   req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, res);
	   }
	   else {
		   res.sendError(HttpServletResponse.SC_NOT_FOUND);
	   }
   }
}
