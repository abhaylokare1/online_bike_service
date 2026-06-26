<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <body>
        
<%
    int f = 0;
     String b = (String) session.getAttribute("txt0");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
//        String query = "SELECT * FROM cbooking WHERE vno = ? AND uemail = ?";
         String query = "SELECT * FROM cbooking WHERE  uemail = ?";
        PreparedStatement ps = con.prepareStatement(query);
//        ps.setString(1, a);  
        ps.setString(1, b);  
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            f = 1;
        }

        if (f == 1) {
            response.sendRedirect("Ufeedback.jsp");
        } else {
         
            response.sendRedirect("Ufeedbackcode2.jsp");
        }
        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

    </body>
</html>
