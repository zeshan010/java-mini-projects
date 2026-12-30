package com.spi.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {
    @Override
	public void contextInitialized(ServletContextEvent event) {
    	 HibernateUtil.init();
    	 System.out.println("Application Started,Hibernate Initialized");
     }
     
     @Override
     public void contextDestroyed(ServletContextEvent event) {
    	 HibernateUtil.shutdown();
    	 System.out.println("Application Stopped,Hibernate Terminated");
     }
}


    