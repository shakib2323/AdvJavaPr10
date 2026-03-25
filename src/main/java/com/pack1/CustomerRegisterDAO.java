package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO 
{

	public int registerCustomer(CustomerBean cb)
	{
		int rowCount=0;
		try
		{
			Connection con=DBconnect.connect();
			PreparedStatement pstmt=con.prepareStatement("insert into customer values (?,?,?,?,?,?,?)");
			pstmt.setString(1, cb.getU_name());
			pstmt.setString(2, cb.getU_password());
			pstmt.setString(3, cb.getU_fname());
			pstmt.setString(4, cb.getU_lname());
			pstmt.setString(4, cb.getU_lname());
			pstmt.setString(5, cb.getU_addr());
			pstmt.setString(6, cb.getU_mailid());
			pstmt.setString(7, cb.getU_mobile());
			rowCount=pstmt.executeUpdate();
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
