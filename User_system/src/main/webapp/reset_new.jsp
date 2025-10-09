<%@ page import="java.sql.*" %>
<%@ include file="includes/db.jsp" %>
<%@ include file="includes/utils.jsp" %>
<%
String email = (String) session.getAttribute("resetEmail");
Boolean verified = (Boolean) session.getAttribute("otpVerified");
if (email == null || verified == null || !verified) {
    response.sendRedirect("reset_request.jsp");
    return;
}
String msg = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String pass = request.getParameter("password");
    String conf = request.getParameter("confirm");
    if (pass != null && pass.equals(conf)) {
        try (Connection c = getConnection()) {
            String hashed = hashPassword(pass);
            PreparedStatement ps = c.prepareStatement("UPDATE users SET password_hash=?, otp=NULL, otp_expiry=NULL WHERE email=?");
            ps.setString(1, hashed);
            ps.setString(2, email);
            ps.executeUpdate();
            session.invalidate();
            msg = "Password changed! <a href='login.jsp'>Login</a>";
        } catch (Exception e) { msg = e.getMessage(); }
    } else msg = "Passwords must match.";
}
%>
<html><body>
<h2>Set New Password</h2>
<form method="post">
New Password: <input type="password" name="password"><br>
Confirm: <input type="password" name="confirm"><br>
<button type="submit">Update Password</button>
</form>
<p><%= msg %></p>
</body></html>
