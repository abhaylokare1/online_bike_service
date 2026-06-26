z<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Service Status</title>
    </head>
    <body>
        <h1>Update Status</h1>
        <%
          
            String a = request.getParameter("txt1"); 

           
            boolean status1 = request.getParameter("status1") != null;
            boolean status2 = request.getParameter("status2") != null;
            boolean status3 = request.getParameter("status3") != null;
            boolean status4 = request.getParameter("status4") != null;
            boolean status5 = request.getParameter("status5") != null;


            if (a != null && !a.trim().isEmpty()) {
                try {
                  
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");

                   
                    String updateQuery = "UPDATE sbooking SET status1 = ?, status2 = ?, status3 = ?, status4 = ?, status5 = ? WHERE vno = ?";
                    PreparedStatement ps = con.prepareStatement(updateQuery);

                    
                    ps.setBoolean(1, status1);
                    ps.setBoolean(2, status2);
                    ps.setBoolean(3, status3);
                    ps.setBoolean(4, status4);
                    ps.setBoolean(5, status5);
                    ps.setString(6, a); 

                    int rowsUpdated = ps.executeUpdate();

              
                    if (rowsUpdated > 0) {
                       response.sendRedirect("AStatus.jsp");
                     
                    } else {
                        out.println("No records found for the given bike number or no changes made.");
                    }

                 
                    con.close();

                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            } else {
                out.println("Invalid bike number provided.");
            }
        %>
    </body>
</html>
