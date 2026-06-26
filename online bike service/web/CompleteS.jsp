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
    String a = "", b = "", c = "", d = "", f = "", g = "", i = "", j = "", k = "", l = "",m="";

    try {
            Class.forName("com.mysql.cj.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
             PreparedStatement ps1 = con.prepareStatement("SELECT * FROM sbooking WHERE sid = ?");
             ps1.setInt(1, vno1);
             ResultSet rs = ps1.executeQuery();

        if (rs.next()) {
           
            a = rs.getString("vbrand");
            b = rs.getString("vservicetype");
            c = rs.getString("vno");
            d = rs.getString("duse");
            f = rs.getString("ftype");
            g = rs.getString("date");
            i = rs.getString("uaddress");
            j = rs.getString("contno");
            k = rs.getString("vservice");
            l = rs.getString("totalcost");
            m   = rs.getString("uemail");

      
            PreparedStatement ps2 = con.prepareStatement("INSERT INTO cbooking (vbrand, vservicetype, vno, duse, ftype, date, contno, uaddress, vservice, totalcost,uemail) VALUES (?, ?, ?, ?, ?, ?, ?,?, ?, ?, ?)");

       
            ps2.setString(1, a);
            ps2.setString(2, b);
            ps2.setString(3, c);
            ps2.setString(4, d);
            ps2.setString(5, f);
            ps2.setString(6, g);
            ps2.setString(7, j);
            ps2.setString(8, i);
            ps2.setString(9, k);
            ps2.setString(10, l);
              ps2.setString(11, m);

          
            int rowsInserted = ps2.executeUpdate();
            

            if (rowsInserted > 0) {
                out.println("<br>Record successfully inserted into the cbooking table.");
                PreparedStatement ps3 = con.prepareStatement("DELETE FROM sbooking WHERE sid = ?");
                ps3.setInt(1, vno1);
                int rowsDeleted = ps3.executeUpdate();
                if (rowsDeleted > 0) {
                   response.sendRedirect("CSall.jsp");
                } else {
                    out.println("<br>Failed to delete the record from sbooking.");
                }
                ps3.close();
            } else {
               response.sendRedirect("CSall.jsp");
            }
            ps2.close();
        } else {
            out.println("No record found for the vehicle number: " + vno1);
        }
        rs.close();
        ps1.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

    </body>
</html>

