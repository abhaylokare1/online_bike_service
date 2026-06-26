<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <% 
            int a = Integer.parseInt(request.getParameter("txt1"));
           
            int b = Integer.parseInt(request.getParameter("txt2"));
            
            String c = request.getParameter("txt3");
           
            int d = Integer.parseInt(request.getParameter("txt4"));
            int dis = b - (b * d / 100);
            
       

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                PreparedStatement ps = con.prepareStatement("UPDATE offer SET charge = ?, offername = ?, discharge = ? ,Oprice=? WHERE id = ?");
                ps.setInt(1, dis);   
                ps.setString(2, c); 
                ps.setInt(3, d);  
                ps.setInt(5, a);
                 ps.setInt(4, b); 
                ps.executeUpdate();
                con.close();
                response.sendRedirect("AOffer.jsp");

            } catch (Exception e) {
                System.out.println(e);
            }
        %>
    </body>
</html>
