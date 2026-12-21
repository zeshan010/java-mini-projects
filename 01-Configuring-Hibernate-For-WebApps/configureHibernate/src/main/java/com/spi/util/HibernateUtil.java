package com.spi.util;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class HibernateUtil {
   private static EntityManagerFactory factory;
   private HibernateUtil() { }
   
   public static void init() {
	   if(factory == null || factory.isOpen()) {
		   factory = Persistence.createEntityManagerFactory("myConfig");
		   System.out.println("EntityManagerFactory created successfully");
	   }
   }
   
   public static EntityManagerFactory getEntityManagerFactory() {
	   if(factory==null || factory.isOpen()) {
		   throw new IllegalStateException("EntityManagerFactory is not initialized or already closed");
	   }
	   return factory;
   }
   
   public static void shutdown() {
	   if(factory != null && factory.isOpen()) {
		   factory.close();
		   System.out.println("EntityManagerFactory Terminated");
	   }	
	   factory=null;
   }
   
}
