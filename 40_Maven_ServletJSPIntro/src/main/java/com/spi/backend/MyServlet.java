package com.spi.backend;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/serv")
public class MyServlet extends HttpServlet {
   protected void doGet(HttpServletRequest req,HttpServletResponse res) throws IOException,ServletException{
	   PrintWriter pw = res.getWriter();
	   pw.print("You Have Clicked The Link");
   }
}
