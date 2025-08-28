package com.connection;

import java.security.MessageDigest;

public class Password {
	 public static String sha256(String input) {
	        try {
	        	
	        	 // Choose hashing algorithm (SHA-256)
	            MessageDigest md = MessageDigest.getInstance("SHA-256");
	            
	            // Convert password to bytes
	            byte[] hash = md.digest(input.getBytes("UTF-8"));
	            
	         // Convert bytes → Hex string
	            StringBuilder sb = new StringBuilder();
	            for (byte b : hash) sb.append(String.format("%02x", b));
	            return sb.toString();
	        } catch (Exception e) { throw new RuntimeException(e); }
	    }
}
