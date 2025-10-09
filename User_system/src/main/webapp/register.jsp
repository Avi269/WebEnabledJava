<%@ page import="java.sql.*" %>
<%@ include file="includes/db.jsp" %>
<%@ include file="includes/utils.jsp" %>
<%
String msg = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String email = request.getParameter("email");
    String pass = request.getParameter("password");
    String conf = request.getParameter("confirm");
    if (email == null || pass == null || conf == null || !pass.equals(conf)) {
        msg = "Passwords must match.";
    } else {
        try (Connection c = getConnection()) {
            PreparedStatement ps = c.prepareStatement("SELECT id FROM users WHERE email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                msg = "Email already exists.";
            } else {
                String hashed = hashPassword(pass);
                PreparedStatement ins = c.prepareStatement("INSERT INTO users(email,password_hash) VALUES(?,?)");
                ins.setString(1, email);
                ins.setString(2, hashed);
                ins.executeUpdate();
                msg = "Registered! <a href='login.jsp'>Login</a>";
            }
        } catch (Exception e) { msg = "Error: " + e.getMessage(); }
    }
}
%>
<html><body>
<h2>Register</h2>
<form method="post">
Email: <input type="email" name="email"><br>
Password: <input type="password" name="password"><br>
Confirm: <input type="password" name="confirm"><br>
<button type="submit">Register</button>
</form>
<p style="color:red;"><%= msg %></p>
</body></html>
