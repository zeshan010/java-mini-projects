package com.spi.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="tblUser")
public class User {
   @Id
   @GeneratedValue(strategy=GenerationType.IDENTITY)
   private int uid;
   @Column(nullable=false)
   private String userName;
   @Column(nullable=false,unique=true)
   private String userEmail;
   @Column(nullable=false)
   private String userPass;
   @Column(nullable=false)
   private String userLocation;
   @Column(nullable=false)
   private String userContact;
   
   public User() { super(); } 

   public User(String userName, String userEmail, String userPass, String userLocation, String userContact) {
	super();
	this.userName = userName;
	this.userEmail = userEmail;
	this.userPass = userPass;
	this.userLocation = userLocation;
	this.userContact = userContact;
   }

   public String getUserName() {
	return userName;
   }

   public void setUserName(String userName) {
	this.userName = userName;
   }

   public String getUserEmail() {
	return userEmail;
   }

   public void setUserEmail(String userEmail) {
	this.userEmail = userEmail;
   }

   public String getUserPass() {
	return userPass;
   }

   public void setUserPass(String userPass) {
	this.userPass = userPass;
   }

   public String getUserContact() {
	return userContact;
   }

   public void setUserContact(String userContact) {
	this.userContact = userContact;
   }

   public int getUid() {
	return uid;
   }

   public String getUserLocation() {
	return userLocation;
   }

   public void setUserLocation(String userLocation) {
	this.userLocation = userLocation;
   }      
}
