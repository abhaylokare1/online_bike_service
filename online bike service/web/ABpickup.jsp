<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Panel</title>
        <%
            String a = (String) session.getAttribute("txt0");
            if (a != null) {
                session.setAttribute("txt0", a);
            } else {
                response.sendRedirect("ulogincode.jsp");
            }
        %>
        <style>
            body {
                margin: 0;
                font-family: Gill Sans, Gill Sans MT, Calibri, Trebuchet MS, sans-serif;}

            /* Admin Panel Layout */
            .admin-panel {
                display: flex;
                height: 100vh;
            }

            /* Sidebar Styling */
            .sidebar {
                text-align:  left;
                position: fixed;
                width: 200px;
                height: 100%;
                background: linear-gradient(45deg,#00004d,#000066, #000099);
                color: white;
                padding: 20px;
                box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            }

            .sidebar h2 {
                text-align: center;
                margin-bottom: 20px;
            }

            .sidebar ul {
                list-style: none;
                padding: 0;
            }

            .sidebar ul li {
                border-bottom: 2px solid #fff;
                margin: 15px 0;
            }

            .sidebar ul li a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                display: block;
                padding: 10px;
                border-radius: 4px;
                transition: background-color 0.3s ease;
            }

            .sidebar ul li a:hover {
                background-color: #34495e;
            }

            /* Dropdown Menu */
            .dropdown-menu {
                display: none;
                list-style: none;
                padding: 0;
                margin: 10px 0 0 15px;
            }

            .dropdown-menu li a {
                font-size: 14px;
                padding: 5px 10px;
            }

            .dropdown:hover .dropdown-menu {
                display: block;
            }

            /* Main Content Styling */
            .main-content {
                flex: 1;
                padding-left: 280px;
                padding-right: 20px;
                background-color: #ecf0f1;
            }
            @media(max-width:1090px){
                .sidebar{
                    width: 60px;

                }
                .main{
                    width: calc(100%-60px);
                    left: 60px;

                }

            }

            table {
                font-family: arial, sans-serif;
                border-collapse: collapse;
                width: 90%; 
            }

            td, th {
                border: 1px solid #dddddd;
                text-align: left;
                padding: 5px;
                font-size: 13px; 
            }

            tr:nth-child(even) {
                background-color: #dddddd;
            }
            td a {
                text-decoration: none;
                background: linear-gradient(45deg,#00004d,#000066, #000099);
                color: #fff;
                padding: 10px 15px;
                border-radius: 5px;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                transition: background-color 0.2s;
            }
            td a:hover {
                background-color: red;
            }
        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    </head>
    <body>
        <div class="admin-panel">
            <!-- Sidebar -->
            <div class="sidebar">
                <h2><span><i class="fa fa-motorcycle"></i></span>&nbsp&nbsp;Mechanic</h2>
                <ul>

                    <li>

                        <a href="Apanel.jsp"><i class="fa fa-empire"></i>&nbsp&nbsp; Dashbord</a>
                    </li>

                    <li class="dropdown">
                        <a href="#"><span><i class="fa fa-edit"></i></span>&nbsp&nbsp; Check Bookings</a>
                        <ul class="dropdown-menu">
                            <li><a href="ABdoorstep.jsp"> Check Door Step</a></li>
                            <li><a href="ABpickup.jsp"> Check Pickup & Drop</a></li>
                            <li><a href="ABinstore.jsp"> Check Instore </a></li>
                        </ul>
                    </li>

                    <li>
                        <a href="AVfeedback.jsp"><i class="fa fa-envelope-open"></i>&nbsp&nbsp;User FeedBack</a>
                    </li>

                    <li class="dropdown">
                        <a href="CSall.jsp"><i class="fa fa-check-square"></i>&nbsp&nbsp; Complete Services</a>
                        <ul class="dropdown-menu">
                            <li><a href="CSdoorstep.jsp"> Complete Door Step</a></li>
                            <li><a href="CSpickup.jsp">Complete Pickup & Drop</a></li>
                            <li><a href="CSinstore.jsp">Complete Instore </a></li>
                        </ul>
                    </li>



                    <li>

                        <a href="AOffer.jsp"><i class="fa fa-calculator"></i>&nbsp&nbsp; Charges & Discounts</a>
                    </li>



                    <li class="dropdown">
                        <a href="#"><span><i class="fa fa-line-chart"></i></span>&nbsp&nbsp;   Update Services</a>
                        <ul class="dropdown-menu">
                            <li><a href="AUHdoorstep.jsp"> Update Door Step</a></li>
                            <!--                        <li><a href="AUHpickup.jsp">Update Pickup & Drop</a></li>
                                                    <li><a href="AUHinstore.jsp">Update Instore </a></li>-->
                        </ul>
                    </li>

                    <li>

                        <a href="logout.jsp">  <i class="fa fa-power-off"></i>&nbsp&nbsp; Logout</a>
                    </li>
                </ul>
            </div>



            <!-- Main Content -->
            <div class="main-content">




                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                        PreparedStatement ps = con.prepareStatement("select * from sbooking where vservicetype=  'Pickup and Drop' ");
                        ResultSet rs = ps.executeQuery();
                %>
                <center><h1>Pickup and Drop</h1>
                </center>    <table border='1' style='border-collapse: collapse; width: 100%; text-align: left;'>
                    <tr>
                        <th>Bike Brand</th>
                        <th>Service Type</th>
                        <th>Vhicale no</th>
                        <th>Use</th>
                        <th>Fule Type</th>
                        <th>Delivery Date </th>
                        <th>Contact No</th>
                        <th>User Address</th>
                        <th>Vehical Services</th>
                        <th>Total Cost</th>
                        <th>User Email</th>
                        <th>Complete service</th>
                    </tr>
                    <%
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getString("vbrand")%></td>
                        <td><%= rs.getString("vservicetype")%></td>
                        <td><%= rs.getString("vno")%></td>
                        <td><%= rs.getString("duse")%></td>
                        <td><%= rs.getString("ftype")%></td>
                        <td><%= rs.getString("date")%></td>
                        <td><%= rs.getString("contno")%></td>
                        <td><%= rs.getString("uaddress")%></td>
                        <td><%= rs.getString("vservice")%></td>
                        <td><%= rs.getString("totalcost")%></td>
                        <td><%= rs.getString("uemail")%></td>
                        <td><div class="complete"><a href="CompleteS.jsp?sid=<%= rs.getInt("sid")%>">Complete</a></div></td>

                    </tr>
                    <%
                        }
                    %>
                </table>
                <%
                    } catch (Exception e) {
                        out.println("Error: " + e.getMessage());
                    }
                %>



            </div>

        </div>
    </body>
</html>











