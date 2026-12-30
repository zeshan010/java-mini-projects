package com.spi.controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logoutServ")
public class LogoutServ extends HttpServlet{
   protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException,ServletException{
	   HttpSession session = req.getSession();
	   session.invalidate();
	   RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/login.jsp");
	   rd.forward(req, res);
   }
}
