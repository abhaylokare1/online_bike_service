

<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
             
  
        int i=Integer.parseInt(request.getParameter("id"));
      
        try
            {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                 PreparedStatement ps=con.prepareStatement("DELETE FROM ahdoorstep  where id=?");
                // pw.println("insert");
                 ps.setInt(1,i);
                  
               
                // ps.setString(2,name);
               ps.executeUpdate();
                 response.sendRedirect("AUHdoorstep.jsp");
                 con.close();
            }
            catch(Exception e)
            {
                out.println(e);
            }
    
%>
    </body>
</html>



              
