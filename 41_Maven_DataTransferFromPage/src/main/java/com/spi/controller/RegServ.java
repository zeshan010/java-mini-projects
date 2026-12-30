package com.spi.controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/regServ")
public class RegServ extends HttpServlet {
   protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException,ServletException{
	   String uname = req.getParameter("uname");
	   String email = req.getParameter("email");
	   String pass = req.getParameter("pass");
	   String contact = req.getParameter("contact");
	   String location = req.getParameter("location");
	   
	   // Setting data to transfer
	   req.setAttribute("username", uname);
	   req.setAttribute("email", email);
	   req.setAttribute("password", pass);
	   req.setAttribute("contact", contact);
	   req.setAttribute("location", location);
	   
	   // Forwarding data to profile page
	   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/profile.jsp");
	   rd.forward(req, res);
    }
}
