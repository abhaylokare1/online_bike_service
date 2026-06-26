<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Receipt</title>
    <style>
        body {
            overflow-x: hidden;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            height: 100vh;
        }
        .receipt-container {
            width: 85%; /* Reduced width */
            max-width: 500px; /* Reduced max-width */
            margin-top: 10px; /* Reduced margin-top */
            padding: 15px; /* Reduced padding */
            border: 1px solid #ddd;
            box-shadow: 0px 0px 8px rgba(0, 0, 0, 0.1);
        }
        .header {
            text-align: center;
            margin-bottom: 15px; /* Reduced margin-bottom */
        }
        .header h1 {
            margin: 0;
            font-size: 20px; /* Reduced font-size */
        }
        .receipt-details {
            margin-bottom: 15px; /* Reduced margin-bottom */
        }
        .receipt-details p {
            font-size: 14px; /* Reduced font-size */
            line-height: 1.4; /* Reduced line-height */
        }
        .receipt-details table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px; /* Reduced margin-top */
        }
        .receipt-details table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 8px; /* Reduced padding */
            text-align: left;
            font-size: 14px; /* Reduced font-size */
        }
        .total {
            text-align: right;
            font-size: 16px; /* Reduced font-size */
            margin-top: 15px; /* Reduced margin-top */
        }
        .footer {
            text-align: center;
            font-size: 12px; /* Reduced font-size */
            margin-top: 20px; /* Reduced margin-top */
        }
        .download-btn {
            display: block;
            margin-top: 15px; /* Reduced margin-top */
            text-align: center;
        }
        .download-btn a {
            padding: 8px 18px; /* Reduced padding */
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px; /* Reduced font-size */
        }
        .download-btn a:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<%
  int a =Integer.parseInt(request.getParameter("sid"));
    try {
        // Establishing DB connection
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");

        // Query to fetch bike service details for a specific user
        PreparedStatement ps = con.prepareStatement("SELECT * FROM sbooking WHERE sid = ?");
        ps.setInt(1, a);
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
        <h1>Receipt</h1>
    </div>

    <div class="receipt-details">
        <p><strong>Customer Email:</strong> <%= rs.getString("uemail") %></p>
        <p><strong>Contact No:</strong> <%= rs.getString("contno") %></p>
        <p><strong>Customer Address:</strong> <%= rs.getString("uaddress") %></p>
        <p><strong>Service Date:</strong> <%= rs.getString("date") %></p>
        <p><strong>Vehicle Brand:</strong> <%= rs.getString("vbrand") %></p>
        <p><strong>Vehicle No:</strong> <%= rs.getString("vno") %></p>
        <p><strong>Service Type:</strong> <%= rs.getString("vservicetype") %></p>
        <p><strong>Fuel Type:</strong> <%= rs.getString("ftype") %></p>

        <table>
            <thead>
                <tr>
                    <th>Package</th>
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
