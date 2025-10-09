<%
String email = (String) session.getAttribute("userEmail");
if (email == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<html><body>
<h2>Welcome, <%= email %></h2>
<p><a href="logout.jsp">Logout</a></p>
</body></html>
