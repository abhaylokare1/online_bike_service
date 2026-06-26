<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Order Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        .order-details {
            background-color: #ffffff;
            border: 1px solid #ddd;
            border-radius: 8px;
            width: 70%;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin: 20px auto;
        }
        .order-details h2 {
            text-align: center;
            color: #333;
        }
        .order-details p {
            margin: 10px 0;
            font-size: 16px;
            color: #555;
        }
        
             .btn {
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

             .btn:hover {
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
    String orderNo = request.getParameter("order"); // Get the order number (vno)
    if (orderNo != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
            PreparedStatement ps = con.prepareStatement("select * from sbooking where vno=?");
            ps.setString(1, orderNo);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
    %>
    <div class="order-details">
        <h2> Cancel Order Details</h2>
        <p><strong>Bike Brand:</strong> <%= rs.getString("vbrand") %></p>
        <p><strong>Service Type:</strong> <%= rs.getString("vservicetype") %></p>
        <p><strong>Vehicle No:</strong> <%= rs.getString("vno") %></p>
        <p><strong>Use:</strong> <%= rs.getString("duse") %></p>
        <p><strong>Fuel Type:</strong> <%= rs.getString("ftype") %></p>
        <p><strong>Delivery Date:</strong> <%= rs.getString("date") %></p>
        <p><strong>Contact No:</strong> <%= rs.getString("contno") %></p>
        <p><strong>User Address:</strong> <%= rs.getString("uaddress") %></p>
        <p><strong>Vehicle Services:</strong> <%= rs.getString("vservice") %></p>
        <p><strong>Total Cost:</strong> <%= rs.getString("totalcost") %></p>
        <p><strong>User Email:</strong> <%= rs.getString("uemail") %></p>
        <center>   <a href="UCanclebookingcode.jsp?sid=<%= rs.getInt("sid") %>" class="btn">Remove Booking</a> </center>
    </div>
    <% 
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    } 
    %>

      
    
</body>
</html>
