package com.spi.util;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class HibernateUtil {
   private static EntityManagerFactory factory;
	
   public static void init() {
	   if(factory==null || !factory.isOpen()) {
		   factory = Persistence.createEntityManagerFactory("myConfig");
		   System.out.println("EntityManagerFactory created successfully");
	   }
   }
   
   public static EntityManagerFactory getEntityManagerFactory() {
	   if(factory==null || !factory.isOpen()) {
		  throw new IllegalStateException("EntityManagerFactory is not initialized or is closed"); 
	   }
	   return factory;
   }
   
   public static void shutdown() {
	   if(factory!=null && factory.isOpen()) {
		   factory.close();
	  	   System.out.println("EntityManagerFactory closed successfully");
	   }
	   factory=null;
   }
}
