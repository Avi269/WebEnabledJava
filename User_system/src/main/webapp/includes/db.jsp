<%@ page import="java.sql.*" %>
<%!
  private static final String DB_URL = "jdbc:mysql://localhost:3306/user_system?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
  private static final String DB_USER = "mysql_user_name_here";
  private static final String DB_PASS = "mysql_user_password_here";

  public Connection getConnection() throws Exception {
      Class.forName("com.mysql.cj.jdbc.Driver");
      return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
  }
%>

