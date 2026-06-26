<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel</title>
      <link rel="stylesheet" href="Admin.css">
       <%    
          String a = (String) session.getAttribute("txt0");
  if (a!= null) {
        session.setAttribute("txt0", a); 
        } else {
           response.sendRedirect("ulogincode.jsp");
        }
      %>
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
  width: 90%; /* Adjust the width as needed */
}

td, th {
  border: 1px solid #dddddd;
  text-align: left;
  padding: 5px; /* Reduced padding */
  font-size: 14px; /* Reduced font size */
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
            font-size: 5px;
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
           
            
    <div class="dashboard">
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
    ResultSet rs = ps.executeQuery();
%>
<center><h1 style="margin-top:50px"> Update Status</h1>
</center>    <table border='1' style='border-collapse: collapse; width: 100%; text-align: left;'>
        <tr>
             <th>Email</th>
            <th>Bike no</th>
            <th>Received</th>
            <th>Inspection</th>
             <th>Repairing</th>
              <th>Complete</th>
             <th>Payment</th>
             <th>Status</th>
       </tr>
        <%
        while (rs.next()) {
        %>
        <tr>
            <td ><%= rs.getString("uemail") %></td>
            <td><%= rs.getString("vno") %></td>
            <td><%= rs.getBoolean("status1") %></td>
             <td><%= rs.getBoolean("status2") %></td>
            <td><%=  rs.getBoolean("status3") %></td>
            <td><%= rs.getBoolean("status4") %></td>
            <td><%=  rs.getBoolean("status5") %></td>
            
            <td><div class="complete"><a style="font-size: 9px; padding: 5px" href="AStatuscode.jsp?uemail=<%= rs.getString("uemail") %>">Update Status</a></div></td>
     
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








 



