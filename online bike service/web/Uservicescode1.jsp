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
                 
                         session.setAttribute("txt0", m); 
        if (m != null) {
        
        } else {
            out.println("<h3>No session attribute 'txt1' found.</h3>");
        }
                   
                   
                   
        String a=request.getParameter("txt1");
        String b=request.getParameter("txt2");
        String c=request.getParameter("txt3");
        String d=request.getParameter("txt4");
        String f=request.getParameter("txt5");
          String g=request.getParameter("txt6");
          String j=request.getParameter("txt7");
          String i=request.getParameter("txt8");
          String k=request.getParameter("txt9");
            String l=request.getParameter("txt10");
               session.setAttribute("txt01", c); 
                    session.setAttribute("txt02", m); 
       int count;  

    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull","root","12345");
        PreparedStatement ps=con.prepareStatement("insert into sbooking(vbrand,vservicetype,vno,duse,ftype,date,contno,uaddress,vservice,totalcost,uemail)values(?,?,?,?,?,?,?,?,?,?,?)");
       
        ps.setString(1, a);
         ps.setString(2, b);
          ps.setString(3, c);
           ps.setString(4, d);
           ps.setString(5, f);
            ps.setString(6, g);
             ps.setString(7, i);
             ps.setString(8,j);
               ps.setString(9,k);
               ps.setString(10,l);
               ps.setString(11,m);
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