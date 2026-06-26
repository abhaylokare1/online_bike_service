<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
               <% 
         int a =Integer.parseInt(request.getParameter("txt1"));
        String b =request.getParameter("txt2");
         int c =Integer.parseInt(request.getParameter("txt3"));
      
       int count;  

    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull","root","12345");
        PreparedStatement ps=con.prepareStatement("insert into ahdoorstep(id,services,rate)values(?,?,?)");
       
        ps.setInt(1, a);
         ps.setString(2, b);
          ps.setInt(3, c);
           
           ps.executeUpdate();
           con.close();
          response.sendRedirect("AUHdoorstep.jsp");

    }
    catch(Exception e)
    {
        System.out.println(e);
    }
        
        
   %>
    </body>
</html>