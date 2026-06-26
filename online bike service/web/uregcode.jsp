<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%-- 
    Document   : uregcode
    Created on : 19 Jan, 2025, 9:51:20 AM
    Author     : gaykwad
--%>


<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
               <% 
                   
                   
        String a=request.getParameter("txt1");
        String b=request.getParameter("txt2");
        String c=request.getParameter("txt3");
        String d=request.getParameter("txt4");
     

    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull","root","12345");
        PreparedStatement ps=con.prepareStatement("insert into ureg(uname,upass,uemail,uphone)values(?,?,?,?)");
       
        ps.setString(1, a);
        ps.setString(2, d);
          ps.setString(3, b);
           ps.setString(4, c);
         
           ps.executeUpdate();
           con.close();
          response.sendRedirect("ulogincode.jsp");

    }
    catch(Exception e)
    {
        System.out.println(e);
    }
        
        
   %>
    </body>
</html>

