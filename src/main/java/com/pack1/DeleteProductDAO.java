package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteProductDAO 
{
   public int delete(String pcode)
   {
	   int rowCount=0;
	   try
	   {
		   Connection con=DBconnect.connect();
		   PreparedStatement pstmt=con.prepareStatement("DELETE FROM products WHERE pcode = ?");
		   pstmt.setString(1, pcode);
		   rowCount=pstmt.executeUpdate();
		   
	   }catch(Exception e)
	   {
		   e.printStackTrace();
	   }
	   return rowCount;
   }
}
