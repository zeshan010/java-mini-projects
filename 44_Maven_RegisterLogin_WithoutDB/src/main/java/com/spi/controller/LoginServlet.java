package com.spi.controller;

import java.io.IOException;
import java.io.PrintWriter;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logServ")
public class LoginServlet extends HttpServlet{
   protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException,ServletException{
	   String email = req.getParameter("email");
	   String pass = req.getParameter("pass");
	   
	   ServletContext context = req.getServletContext();
	   String rEmail = (String)context.getAttribute("regEmail");
	   String rUname = (String)context.getAttribute("regUname");
	   String rPass = (String)context.getAttribute("regPass");
	   
	   res.setContentType("text/html");
	   
	   if(email.equals(rEmail) && BCrypt.checkpw(pass, rPass)) {
		   HttpSession session = req.getSession();
		   session.setAttribute("model_name", rUname);
		   req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, res);
	   }else {
		   PrintWriter pw = res.getWriter();
		   pw.print("<p style=\"color:red;\">Invalid Email or Password</p>");
		   req.getRequestDispatcher("/WEB-INF/views/login.jsp").include(req, res);
	   }
	   
   }
}
