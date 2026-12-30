package com.spi.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/loginReg")
public class loginRegServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String mode = req.getParameter("mode");
		
		if (mode == null || mode.isEmpty()) {
            mode = "login";
        }
		
		req.setAttribute("mode", mode);		
		req.getRequestDispatcher("/WEB-INF/apps/loginReg.jsp").forward(req, res);
	}
}