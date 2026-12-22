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
   @Column
   private String userName;
   @Column
   private String userEmail;
   @Column
   private String userPass;
   @Column
   private Long userContact;
   
   public User() { super(); }

   public User(String userName, String userEmail, String userPass, Long userContact) {
	super();
	this.userName = userName;
	this.userEmail = userEmail;
	this.userPass = userPass;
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

   public Long getUserContact() {
	return userContact;
   }

   public void setUserContact(Long userContact) {
	this.userContact = userContact;
   }

   public int getUid() {
	return uid;
   }   
}
