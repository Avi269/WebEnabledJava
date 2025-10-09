<%@ page import="java.sql.*" %>
<%@ include file="includes/db.jsp" %>
<%@ include file="includes/utils.jsp" %>
<%
String msg = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String email = request.getParameter("email");
    String pass = request.getParameter("password");
    try (Connection c = getConnection()) {
        PreparedStatement ps = c.prepareStatement("SELECT password_hash FROM users WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next() && hashPassword(pass).equals(rs.getString("password_hash"))) {
            session.setAttribute("userEmail", email);
            response.sendRedirect("home.jsp");
            return;
        } else msg = "Invalid credentials.";
    } catch (Exception e) { msg = e.getMessage(); }
}
%>
<html><body>
<h2>Login</h2>
<form method="post">
Email: <input type="email" name="email"><br>
Password: <input type="password" name="password"><br>
<button type="submit">Login</button>
</form>
<p><%= msg %></p>
<a href="register.jsp">Register</a> | <a href="reset_request.jsp">Forgot password?</a>
</body></html>
