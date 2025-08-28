package com.model;

import java.sql.Timestamp;

public class AdminRequest {
	    private int id;
	    private int userId;
	    private Timestamp requestDate;
	    private String status;
	    private String userName;
	    private String userEmail;
	    
	    
		public int getId() {
			return id;
		}
		public void setId(int id) {
			this.id = id;
		}
		public int getUserId() {
			return userId;
		}
		public void setUserId(int userId) {
			this.userId = userId;
		}
		public Timestamp getRequestDate() {
			return requestDate;
		}
		public void setRequestDate(Timestamp requestDate) {
			this.requestDate = requestDate;
		}
		public String getStatus() {
			return status;
		}
		public void setStatus(String status) {
			this.status = status;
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
	    
}
