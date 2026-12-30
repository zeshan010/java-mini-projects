package com.spi.controller;

import java.io.IOException;
import com.spi.dao.UserDAO;
import com.spi.dao.UserDAOImpl;
import com.spi.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDao = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // 1. Get data from registration form
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String location = request.getParameter("location");
        String password = request.getParameter("password");
        String contact = request.getParameter("contact");

        // 2. Hash the password
        String hashedPassword = BCrypt.hashpw(password,BCrypt.gensalt());

        // 3. Create User object
        User user = new User();

        user.setUserName(username);
        user.setUserEmail(email);
        user.setUserPass(hashedPassword);
        user.setUserLocation(location);
        user.setUserContact(contact);

        // 4. Save user using DAO
        try {
            userDao.saveUser(user);
            response.sendRedirect(request.getContextPath() + "/loginReg?mode=login&success=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/loginReg?mode=register&error=true");        
        }
    }
}