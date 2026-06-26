<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Session check (top of file)
    String a = (String) session.getAttribute("txt0");
    if (a == null) {
        response.sendRedirect("ulogincode.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Suit - Update Status</title>
    <link rel="stylesheet" href="Admin.css">
    <style>
        navbar1 {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            padding: 10px 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .logo {
            padding-top: 15px;
            font-size: 24px;
            color: orange;
            font-weight: bold;
        }

        .search-bar1 {
            padding: 5px 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            outline: none;
            border-bottom: 2px solid;
            background: transparent;
        }

        .dashboard1 {
            padding-left: 5px;
            display: flex;
            justify-content: space-around;
            margin-top: 10px;
        }

        .card1 {
            height: 70px;
            width: 260px;
            padding: 15px;
            color: white;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .green { background-color: #4CAF50; }
        .orange { background-color: #FF9800; }
        .blue { background-color: #2196F3; }

        .link1 { text-decoration: none; }

        table {
            font-family: arial, sans-serif;
            border-collapse: collapse;
            width: 90%;
            margin: 20px 0;
        }

        td, th {
            border: 1px solid #dddddd;
            text-align: left;
            padding: 5px;
            font-size: 14px;
        }

        tr:nth-child(even) {
            background-color: #dddddd;
        }

        .insert {
            padding-bottom: 30px;
        }

        .border {
            border: none;
            outline: none;
            border-bottom: 2px solid;
            background: transparent;
        }

        input[type="submit"] {
            padding: 5px 10px;
            font-size: 12px;
            width: auto;
            background: linear-gradient(45deg, #00004d, #000066, #000099);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background: linear-gradient(45deg, #000099, #000066, #00004d);
        }

        td input[type="checkbox"] {
            transform: scale(1.2);
        }

        td a {
            text-decoration: none;
            background: linear-gradient(45deg, #00004d, #000066, #000099);
            color: #fff;
            padding: 10px 15px;
            border-radius: 5px;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
            transition: background-color 0.2s;
        }

        td a:hover {
            background-color: red;
        }

        .admin-panel {
            display: flex;
        }

        .sidebar {
            width: 220px;
            background: #333;
            min-height: 100vh;
            color: white;
            padding-top: 20px;
        }

        .sidebar h2 {
            padding-left: 15px;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar ul li {
            padding: 10px 20px;
        }

        .sidebar ul li a {
            color: white;
            text-decoration: none;
        }

        .dropdown-menu {
            padding-left: 20px;
        }

        .main-content {
            flex-grow: 1;
            padding: 20px;
        }

        h1 {
            color: #00004d;
        }
    </style>
</head>
<body>
<div class="admin-panel">
   
    <div class="sidebar">
        <h2><i class="fa fa-motorcycle"></i>&nbsp;&nbsp;Machanic</h2>
        <ul>
            <li><a href="Apanel.jsp"><i class="fa fa-empire"></i>&nbsp;&nbsp;Dashboard</a></li>
            <li class="dropdown">
                <a href="#"><i class="fa fa-edit"></i>&nbsp;&nbsp;Check Bookings</a>
                <ul class="dropdown-menu">
                    <li><a href="ABdoorstep.jsp">Check Door Step</a></li>
                    <li><a href="ABpickup.jsp">Check Pickup & Drop</a></li>
                    <li><a href="ABinstore.jsp">Check Instore</a></li>
                </ul>
            </li>
            <li><a href="AVfeedback.jsp"><i class="fa fa-envelope-open"></i>&nbsp;&nbsp;User Feedback</a></li>
            <li class="dropdown">
                <a href="CSall.jsp"><i class="fa fa-check-square"></i>&nbsp;&nbsp;Complete Services</a>
                <ul class="dropdown-menu">
                    <li><a href="CSdoorstep.jsp">Complete Door Step</a></li>
                    <li><a href="CSpickup.jsp">Complete Pickup & Drop</a></li>
                    <li><a href="CSinstore.jsp">Complete Instore</a></li>
                </ul>
            </li>
            <li><a href="AOffer.jsp"><i class="fa fa-calculator"></i>&nbsp;&nbsp;Charges & Discounts</a></li>
            <li class="dropdown">
                <a href="#"><i class="fa fa-line-chart"></i>&nbsp;&nbsp;Update Services</a>
                <ul class="dropdown-menu">
                    <li><a href="AUHdoorstep.jsp">Update Door Step</a></li>
                </ul>
            </li>
            <li><a href="logout.jsp"><i class="fa fa-power-off"></i>&nbsp;&nbsp;Logout</a></li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="dashboard1">
            <div class="card1 green"><a href="CSallSearch.jsp" style="color: white; font-size: 25px;">Complete Bikes</a></div>
            <div class="card1 orange"><a href="AStatus.jsp" style="color: white; font-size: 25px;">Status</a></div>
            <div class="card1 blue"><a href="Servicemenu.jsp" style="color: white; font-size: 25px;">Service Menu</a></div>
        </div>

        <h1>Update Status</h1>
        <%
            String id = request.getParameter("uemail");
            if (id != null && !id.isEmpty()) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345")) {
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM sbooking WHERE uemail = ?");
                        ps.setString(1, id);
                        ResultSet rs = ps.executeQuery();
                        if (rs.next()) {
        %>
        <form action="AStatusupdate.jsp" method="post">
            <table>
                <tr>
                    <th>Bike No</th>
                    <th>Received</th>
                    <th>Inspection</th>
                    <th>Repairing</th>
                    <th>Complete</th>
                    <th>Payment</th>
                </tr>
                <tr>
                    <td><input type="text" name="txt1" value="<%= rs.getString("vno") %>" readonly></td>
                    <td><input type="checkbox" name="status1" <%= rs.getBoolean("status1") ? "checked" : "" %>></td>
                    <td><input type="checkbox" name="status2" <%= rs.getBoolean("status2") ? "checked" : "" %>></td>
                    <td><input type="checkbox" name="status3" <%= rs.getBoolean("status3") ? "checked" : "" %>></td>
                    <td><input type="checkbox" name="status4" <%= rs.getBoolean("status4") ? "checked" : "" %>></td>
                    <td><input type="checkbox" name="status5" <%= rs.getBoolean("status5") ? "checked" : "" %>></td>
                </tr>
                <tr>
                    <td colspan="6" style="text-align: center;">
                        <input type="submit" value="Update Status">
                    </td>
                </tr>
            </table>
        </form>
        <%
                        } else {
                            out.println("<h3>No record found for the provided ID: " + id + "</h3>");
                        }
                    }
                } catch (Exception e) {
                    out.println("<h3>Error: " + e.getMessage() + "</h3>");
                }
            } else {
                out.println("<h3>Missing or invalid 'uemail' parameter.</h3>");
            }
        %>
    </div>
</div>
</body>
</html>
