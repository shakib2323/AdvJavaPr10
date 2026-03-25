package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnect 
{

	private static Connection con=null;
	private DBconnect() {}
	static
	{
		try
		{
			Class.forName(DBinfo.driver);
			con=DriverManager.getConnection(DBinfo.dburl,DBinfo.dbname,DBinfo.dbpwd);
		}catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	public static Connection connect()
	{
		return con;
	}
}
