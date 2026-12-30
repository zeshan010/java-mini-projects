package com.spi.dao;

import com.spi.entity.User;

public interface UserDAO {
   // Insert Operation	
   void saveUser(User user);
   
   // Find Operation
   User getUserByEmail(String email);
}
