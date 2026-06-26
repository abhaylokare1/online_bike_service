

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
             String n=request.getParameter("t2");
         //    out.println(n);
        int i=Integer.parseInt(request.getParameter("t1"));
       // out.println(i);
         int p=Integer.parseInt(request.getParameter("t3"));
         //out.println(p);
        try
            {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                 PreparedStatement ps=con.prepareStatement("update ahdoorstep set services=?,rate=?  where id=?");
                // pw.println("insert");
                 ps.setString(1,n);
                  ps.setInt(2,p);
                 ps.setInt(3,i);
               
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