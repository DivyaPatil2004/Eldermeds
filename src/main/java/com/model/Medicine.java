package com.model;

import java.sql.Timestamp;

public class Medicine {
	    private int id;
	    private String name;
	    private String type;
	    private String description;
	    private Timestamp createdAt;
	    private Timestamp updatedAt;
	    
	    
		public Medicine() {
			super();
			
		}
		public Medicine(int id, String name, String type, String description, Timestamp createdAt,
				Timestamp updatedAt) {
			super();
			this.id = id;
			this.name = name;
			this.type = type;
			this.description = description;
			this.createdAt = createdAt;
			this.updatedAt = updatedAt;
		}
		public int getId() {
			return id;
		}
		public void setId(int id) {
			this.id = id;
		}
		public String getName() {
			return name;
		}
		public void setName(String name) {
			this.name = name;
		}
		public String getType() {
			return type;
		}
		public void setType(String type) {
			this.type = type;
		}
		public String getDescription() {
			return description;
		}
		public void setDescription(String description) {
			this.description = description;
		}
		public Timestamp getCreatedAt() {
			return createdAt;
		}
		public void setCreatedAt(Timestamp createdAt) {
			this.createdAt = createdAt;
		}
		public Timestamp getUpdatedAt() {
			return updatedAt;
		}
		public void setUpdatedAt(Timestamp updatedAt) {
			this.updatedAt = updatedAt;
		}
		
		
	    	
		
		
	    
	    
}
