package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class DAO {
	private String driver = "com.mysql.cj.jdbc.Driver";
	private String url = "jdbc:mysql://localhost:3306/java_salao_s?useLegacyDatetimeCode=false&serverTimezone=America/Sao_Paulo";
	private String user = "root";
	private String password = "";

	public Connection getConnection() throws SQLException{
		try {
			Class.forName(driver);
			System.out.println("Conexao estabelecida!");
			return DriverManager.getConnection(url,user,password);
		}catch(ClassNotFoundException e){
			throw new SQLException("Driver JDBC do MySQL não encontrado: " + e.getMessage(), e);
		}
	}
	
	
}
