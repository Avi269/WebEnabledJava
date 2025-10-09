<%@ page import="java.sql.*, java.sql.Timestamp" %>
<%@ include file="includes/db.jsp" %>
<%
String email = (String) session.getAttribute("resetEmail");
if (email == null) { response.sendRedirect("reset_request.jsp"); return; }
String msg = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String otp = request.getParameter("otp");
    try (Connection c = getConnection()) {
        PreparedStatement ps = c.prepareStatement("SELECT otp, otp_expiry FROM users WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            String dbOtp = rs.getString("otp");
            Timestamp exp = rs.getTimestamp("otp_expiry");
            if (dbOtp != null && dbOtp.equals(otp) && exp.after(new Timestamp(System.currentTimeMillis()))) {
                session.setAttribute("otpVerified", true);
                response.sendRedirect("reset_new.jsp");
                return;
            } else msg = "Invalid or expired OTP.";
        }
    } catch (Exception e) { msg = e.getMessage(); }
}
%>
<html><body>
<h2>Enter OTP sent to <%= email %></h2>
<form method="post">
OTP: <input type="text" name="otp"><br>
<button type="submit">Verify</button>
</form>
<p><%= msg %></p>
</body></html>
