package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminLoginDAO
{

	public AdminBean checkAdminLogin(String uname,String pword)
	{
		AdminBean abean=null;
		try
		{
			Connection con=DBconnect.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from admin where uname=? and pword=?");
			pstmt.setString(1, uname);
			pstmt.setString(2, pword);
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				abean=new AdminBean();
				abean.setA_uname(rs.getString(1));
				abean.setA_pwd(rs.getString(2));
				abean.setA_fname(rs.getString(3));
				abean.setA_lname(rs.getString(4));
				abean.setA_addr(rs.getString(5));
				abean.setA_mail(rs.getString(6));
				abean.setA_phno(rs.getString(7));
			}
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		if(uname==null || pword==null)
		{
			 System.out.println("No admin found for user: " + uname);
		}else
		{
			System.out.println("User found");
		}
		return abean;
	}
	
}
