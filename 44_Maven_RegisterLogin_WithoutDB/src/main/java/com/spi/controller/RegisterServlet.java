package com.spi.controller;

import java.io.IOException;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/regServ")
public class RegisterServlet extends HttpServlet{
   protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException,ServletException{
	   String uname = req.getParameter("uname");
	   String email = req.getParameter("email");
	   String pass = req.getParameter("pass");
	   String contact = req.getParameter("contact");
	   
	   String passCrypt = BCrypt.hashpw(pass,BCrypt.gensalt(12));
	   
	   ServletContext context = req.getServletContext();
	   context.setAttribute("regUname",uname);
	   context.setAttribute("regEmail", email);
	   context.setAttribute("regPass", passCrypt);
	   context.setAttribute("regContact", contact);
	   
	   req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
   }
}
