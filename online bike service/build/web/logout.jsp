<%-- 
    Document   : logout
    Created on : 19 Jan, 2025, 11:18:15 AM
    Author     : gaykwad
--%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="javax.servlet.*, javax.servlet.http.*" session="true"%>
<html>
<body>
    <%
 
    session.invalidate();
    response.sendRedirect("ulogincode.jsp");
    %>
</body>
</html>