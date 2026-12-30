package com.spi.controller;

import java.io.IOException;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/encrypt")
public class EncryptPass extends HttpServlet {
   protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException,ServletException{
	   String pass = req.getParameter("pass");
	   String hasPas = BCrypt.hashpw(pass, BCrypt.gensalt(12));
	   req.setAttribute("encryptPass", hasPas);
	   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/profile.jsp");
	   rd.forward(req, res);
   }
}
