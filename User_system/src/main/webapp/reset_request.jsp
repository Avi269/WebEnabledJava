<%@ page import="java.sql.*, java.sql.Timestamp" %>
<%@ include file="includes/db.jsp" %>
<%@ include file="includes/utils.jsp" %>
<%
String msg = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String email = request.getParameter("email");
    try (Connection c = getConnection()) {
        PreparedStatement ps = c.prepareStatement("SELECT id FROM users WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            String otp = genOTP(6);
            Timestamp exp = new Timestamp(System.currentTimeMillis() + 15 * 60 * 1000);
            PreparedStatement upd = c.prepareStatement("UPDATE users SET otp=?, otp_expiry=? WHERE email=?");
            upd.setString(1, otp);
            upd.setTimestamp(2, exp);
            upd.setString(3, email);
            upd.executeUpdate();
            sendEmail(email, "Your OTP", "Your OTP is: " + otp);
            session.setAttribute("resetEmail", email);
            response.sendRedirect("reset_verify.jsp");
            return;
        } else msg = "Email not found.";
    } catch (Exception e) { msg = e.getMessage(); }
}
%>
<html><body>
<h2>Reset Password</h2>
<form method="post">
Email: <input type="email" name="email"><br>
<button type="submit">Send OTP</button>
</form>
<p><%= msg %></p>
</body></html>
