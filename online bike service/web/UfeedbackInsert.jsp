<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
               <% 
                     String m = (String) session.getAttribute("txt0");
        
        if (m != null) {
  
        } else {
            out.println("<h3>No session attribute 'txt1' found.</h3>");
        }
           
                   
        String a=request.getParameter("txt1");
        String c=request.getParameter("txt3");
        String d=request.getParameter("txt4");
        String f=request.getParameter("txt5");
          session.setAttribute("txt0", m);
       int count;  

    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull","root","12345");
        PreparedStatement ps=con.prepareStatement("insert into ufeedback(uname,uemail,urating,ufeedback,usrecommend)values(?,?,?,?,?)");
       
        ps.setString(1, a);
         ps.setString(2, m);
          ps.setString(3, c);
           ps.setString(4, d);
           ps.setString(5, f);
           ps.executeUpdate();
           con.close();
          response.sendRedirect("thanku.jsp");

    }
    catch(Exception e)
    {
        System.out.println(e);
    }
        
        
   %>
    </body>
</html>