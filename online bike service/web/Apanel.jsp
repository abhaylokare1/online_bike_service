<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel</title>
    <link rel="stylesheet" href="Admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        body{
            font-family: Gill Sans, Gill Sans MT, Calibri, Trebuchet MS, sans-serif;
        }
    </style>
</head>
 <%    
          String a = (String) session.getAttribute("txt0");
  if (a!= null) {
        session.setAttribute("txt0", a); 
        } else {
           response.sendRedirect("ulogincode.jsp");
        }
      %>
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
            
            
            <header class="navbar">
               
        
    </header>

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
        </div>
    </div>
</body>
</html>
