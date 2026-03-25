package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO
{

	public CustomerBean checkCustomerLogin(String uname, String pword) {
	    CustomerBean ubean = null;
	    String sql = "SELECT uname, pword, ufname, ulname, addr, mid, phno FROM customer WHERE uname = ? AND pword = ?";

	    System.out.println("DAO called with uname='" + uname + "', pword='" + pword + "'");

	    try (Connection con = DBconnect.connect();
	         PreparedStatement pstmt = con.prepareStatement(sql)) {

	        pstmt.setString(1, uname);
	        pstmt.setString(2, pword);

	        System.out.println("Executing query...");
	        try (ResultSet rs = pstmt.executeQuery()) {
	            if (rs.next()) {
	                System.out.println("DAO: user matched in DB");
	                ubean = new CustomerBean();
	                ubean.setU_name(rs.getString(1));
	                ubean.setU_password(rs.getString(2));
	                ubean.setU_fname(rs.getString(3));
	                ubean.setU_lname(rs.getString(4));
	                ubean.setU_addr(rs.getString(5));
	                ubean.setU_mailid(rs.getString(6));
	                ubean.setU_mobile(rs.getString(7));
	            } else {
	                System.out.println("DAO: no rows returned by query");
	            }
	        }
	    } catch (Exception e) {
	        System.out.println("DAO error:");
	        e.printStackTrace();
	    }

	    return ubean;
	}
}