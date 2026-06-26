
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
                font-family: Gill Sans, Gill Sans MT, Calibri, Trebuchet MS, sans-serif;
            }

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
                width: 100%;
            }

            td, th {
                border: 1px solid #dddddd;
                text-align: left;
                padding: 8px;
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

            .insert{
                padding-bottom: 30px;
            }
            .border{
                border: none;
                outline: none;
                border-bottom: 2px solid;
                background:transparent;
            }   

            .border:focus{
                border-bottom: 2px solid;
            }


            button{
                background: linear-gradient(45deg,#00004d,#000066, #000099);
                color: #fff;
                padding: 10px 15px;
                border-radius: 5px;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                transition: background-color 0.2s;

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
                        <a href="#"><span><i class="fa fa-line-chart"></i></span>&nbsp&nbsp;  Update Services</a>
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
                <center><h1> Update Charges & Offers</h1> 
                </center>

                <div class="insert">
                    <form action="AOffercode.jsp">
                        <center>
                            <input type="text" class="border" name="txt1" placeholder="Enter Id" required="">&nbsp
                            <input type="text" class="border" name="txt2" placeholder="Enter Charge" required="">&nbsp
                            <input type="text" class="border" name="txt3"placeholder="Enter New Offer Name" required="">&nbsp
                            <input type="text" class="border" name="txt4"placeholder="Enter Discount Value" required=""><br>
                        </center><br>

                        <center>  <button type="submit">Submit</button></center>
                    </form>
                </div>


                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                        PreparedStatement ps = con.prepareStatement("select * from offer ");
                        ResultSet rs = ps.executeQuery();
                %>
                <table border='1' style='border-collapse: collapse; width: 100%; text-align: left;'>
                    <tr>

                        <th>id</th>
                        <th>  Service Name</th>
                        <th>  OriginalCharge</th>
                        <th>  Discount Charge</th>
                        <th> Offer Name</th>
                        <th> Discount</th>
                        <!--            <th>Update</th>-->
                    </tr>
                    <%
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("id")%></td>
                        <td><%= rs.getString("Sname")%></td>
                        <td><%= rs.getInt("Oprice")%></td>
                        <td><%= rs.getInt("charge")%></td>
                        <td><%= rs.getString("offername")%></td>
                        <td><%= rs.getInt("discharge")%>%</td>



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













