<%@page import="java.sql.*"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Panel</title>
        <link rel="stylesheet" href="Admin.css">
        <style>
            body{
                font-family: Gill Sans, Gill Sans MT, Calibri, Trebuchet MS, sans-serif;
            }

            navbar1{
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
                background:transparent;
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

            .card h2 {
                font-size: 48px;

                margin-bottom: 10px;
            }

            .green { background-color: #4CAF50; 

            }
            .orange { background-color: #FF9800; 

            }
            .blue { background-color: #2196F3; 

            }
            .link1{
                text-decoration: none;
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


            .insert{
                padding-bottom: 30px;
            }
            .border{
                border: none;
                outline: none;
                border-bottom: 2px solid;
                background:transparent;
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
                            <li><a href="AUHpickup.jsp">Update Pickup & Drop</a></li>
                            <li><a href="AUHinstore.jsp">Update Instore </a></li>
                        </ul>
                    </li>

                    <li>
                        <a href="logout.jsp">  <i class="fa fa-power-off"></i>&nbsp&nbsp; Logout</a>
                    </li>

                </ul>
            </div>


            <!-- Main Content -->
            <div class="main-content">
                <header class="navbar1">
                    <!-- Search Form (Uncomment and correct it if necessary) -->
                    <form action="Sevicemenu.jsp" method="GET">
                        <div class="logo">
                            Search here &nbsp; <input type="text"id="searchInput" onkeyup="searchTable()" placeholder="Search..." class="search-bar1">

                        </div>
                    </form>
                </header>

                <div class="dashboard1">
                    <div class="card green" style="padding-top: 50px; border-radius: 10px; margin-top: 20px">
                        <a href="CSallSearch.jsp" style="text-decoration: none; color: white; font-size: 25px;"  > Complete Bikes </a>

                    </div>
                    <div class="card orange" style="padding-top: 50px; border-radius: 10px; margin-top: 20px">
                        <a href="AStatus.jsp" style="text-decoration: none; color: white; font-size: 25px;  "  >Status </a>
                    </div>
                    <div class="card blue" style="padding-top: 50px; border-radius: 10px; margin-top: 20px">
                        <a href="Servicemenu.jsp" style="text-decoration: none; color: white; font-size: 25px;  "  > Service Menu</a>
                    </div>
                </div>

                <%

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");

                        PreparedStatement ps = con.prepareStatement("select * from sbooking  ");
                //   ps.setString(1, a);
                        ResultSet rs = ps.executeQuery();
                %>
                <center><h1> Print The Page For Employee</h1>
                </center>   
                <!--<input type="text" id="searchInput" onkeyup="searchTable()" placeholder="Search for names..">-->
                <table  id="nameTable">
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
                        <th>User Email</th>
                        <th>Total Cost</th>
                        <th>Print menu</th>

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
                        <td><%= rs.getString("uemail")%></td>
                        <td><%= rs.getString("totalcost")%></td>
                        <td><div class="complete"><a href="Servicemenucode.jsp?sid=<%= rs.getInt("sid")%>">Print</a></div></td>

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
        <script>
            function searchTable() {
                // Get the search input value
                var input = document.getElementById("searchInput").value.toLowerCase();

                // Get the table and its rows
                var table = document.getElementById("nameTable");
                var rows = table.getElementsByTagName("tr");

                // Loop through all table rows (skipping the header row)
                for (var i = 1; i < rows.length; i++) {
                    var cells = rows[i].getElementsByTagName("td");
                    var rowText = "2"; // Initialize a variable to store concatenated text from all columns

                    // Concatenate the text from all columns of the row
                    for (var j = 0; j < cells.length; j++) {
                        rowText += cells[j].textContent || cells[j].innerText;
                    }

                    // Check if the row contains the search input
                    if (rowText.toLowerCase().indexOf(input) > -1) {
                        rows[i].style.display = "";
                    } else {
                        rows[i].style.display = "none";
                    }
                }
            }
        </script>
    </body>
</html>
