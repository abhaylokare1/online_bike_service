<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                margin: 0;
                padding: 20px;
            }

            .container {
                display: flex;
                flex-wrap: wrap;
                gap: 20px;
                justify-content: space-around;
            }

            .order-card {
                background-color: #ffffff;
                border: 1px solid #ddd;
                border-radius: 8px;
                width: 250px; /* Smaller size */
                padding: 15px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                margin-bottom: 20px;
                text-align: center;
            }

            .order-card h3 {
                margin-top: 0;
                font-size: 16px;
                color: #333;
            }

            .order-card p {
                margin: 8px 0;
                font-size: 14px;
                color: #555;
            }

            .order-card .btn {
                display: inline-block;
                margin-top: 10px;
                padding: 8px 15px;
                background-color: red;
                color: white;
                text-align: center;
                text-decoration: none;
                border-radius: 4px;
                font-size: 14px;
                transition: background-color 0.3s;
            }

            .order-card .btn:hover {
                background-color: #2980b9;
            }

            /* Optional: Add spacing for headings */
            h1 {
                text-align: center;
                color: #333;
            }
        </style>
    </head>
    <body>
        <%    
        String a = (String) session.getAttribute("txt0");
        if (a != null) {
            session.setAttribute("txt0", a); 
        } else {
            response.sendRedirect("ureg.jsp");
        }
        %>

        <% try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");

            PreparedStatement ps = con.prepareStatement("select * from cbooking where uemail=?");
            ps.setString(1, a);
            ResultSet rs = ps.executeQuery();
        %>

        <center><h1>Complete All Booking Orders</h1></center>
        <div class="container">
            <% while (rs.next()) { %>
                <div class="order-card">
                    <h3><%= rs.getString("vbrand") %></h3> <!-- Display bike brand -->
                    <p><strong>Service Type:</strong> <%= rs.getString("vservicetype") %></p> <!-- Display service type -->
                    <p><strong>Delivery Date:</strong> <%= rs.getString("date") %></p> <!-- Display delivery date -->
                    <a href="UOrderviewdetail.jsp?order=<%= rs.getString("vno") %>" class="btn">View Details</a> <!-- Link to details page -->
                </div>
            <% } %>
        </div>

        <% } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } %>
        
    </body>
</html>
