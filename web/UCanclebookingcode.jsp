<%-- 
    Document   : UCanclebookingcode
    Created on : 8 Feb, 2025, 10:01:48 PM
    Author     : gaykwad
--%>

<%-- 
    Document   : CompleteS
    Created on : 5 Jan, 2025, 7:45:22 PM
    Author     : gaykwad
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Product</title>
    </head>
    <body>
       
<%
    int vno1 =Integer.parseInt(request.getParameter("sid"));
   

    try {
            Class.forName("com.mysql.cj.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
               PreparedStatement ps3 = con.prepareStatement("DELETE FROM sbooking WHERE sid = ?");
                ps3.setInt(1, vno1);
                int rowsDeleted = ps3.executeUpdate();
                if (rowsDeleted > 0) {
                   response.sendRedirect("UCanclebooking.jsp");
                } else {
                    out.println("<br>Failed to delete the booking.");
                   
                }
              
           
       con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

    </body>
</html>

