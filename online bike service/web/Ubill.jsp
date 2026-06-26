<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> Receipt</title>
    <style>
        body {
            overflow-x: hidden;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            height: 100%;
        }
        .receipt-container {
            width: 400px;
        max-width: 500px;
            margin-top: 20px;
            padding: 20px;
            border: 1px solid #ddd;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        .header {
            text-align: center;
            margin-bottom: 20px;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .receipt-details {
            margin-bottom: 20px;
        }
        .receipt-details p {
            font-size: 16px;
            line-height: 1.6;
        }
        .receipt-details table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .receipt-details table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 10px;
            text-align: left;
        }
        .total {
            text-align: right;
            font-size: 18px;
            margin-top: 20px;
        }
        .footer {
            text-align: center;
            font-size: 14px;
            margin-top: 30px;
        }
        .download-btn {
            display: block;
            margin-top: 20px;
            text-align: center;
        }
        .download-btn a {
            padding: 10px 20px;
            background-color: red;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
        }
        .download-btn a:hover {
            background-color: red;
        }
    </style>
</head>
<body>

<%
    String a =  (String) session.getAttribute("txt0");
    try {
        // Establishing DB connection
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");

        // Query to fetch bike service details for a specific user
        PreparedStatement ps = con.prepareStatement("SELECT * FROM sbooking WHERE uemail = ?");
        ps.setString(1, a);
        ResultSet rs = ps.executeQuery();
        
        // Check if the ResultSet contains any data
        if (!rs.next()) {
            out.println("No service records found for this user.");
            return;  // Exit if no results
        }

      
        do {
%>

<div class="receipt-container">
    <div class="header">
        <h1> Receipt</h1>
    </div>

    <div class="receipt-details">
        <strong>Customer Email:</strong> <%= rs.getString("uemail") %><br>
       <strong>Contact No:</strong> <%= rs.getString("contno") %><br>
        <strong>Customer Address:</strong> <%= rs.getString("uaddress") %><br>
       <strong>Service Date:</strong> <%= rs.getString("date") %><br>
        <strong>Vehicle Brand:</strong> <%= rs.getString("vbrand") %><br>
        <strong>Vehicle No:</strong> <%= rs.getString("vno") %><br>
        <strong>Service Type:</strong> <%= rs.getString("vservicetype") %><br>
       

        <table>
            <thead>
                <tr>
                    <th>Selected Services</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><%= rs.getString("vservice") %><br></td>
                </tr>
            </tbody>
        </table>
    </div>

    <div class="total">
        <p><strong>Total Amount:</strong> Rs <%= rs.getString("totalcost") %></p>
    </div>

    <div class="footer">
        <p>Thank you for choosing our service!</p>
        <p>Online Bike Service | Address: 123 Main St, Solapur, INDIA</p>
    </div>

    <div class="download-btn">
        <a href="javascript:window.print();">Download Receipt</a>
    </div>
</div>

<%
        } while (rs.next()); // Continue to the next row in the ResultSet
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</body>
</html>