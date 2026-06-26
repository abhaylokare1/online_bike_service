<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Motorcycle Service Status</title>
    <style>
        /* Basic styling for the container */
        .status-container {
            width: 100%;
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background-color: #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

       
   
        /* Styling for status flow */
        .status-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
            position: relative;
        }

        .status-step {
            position: relative;
            width: 18%;
            height: 30px;
            border-radius: 5px;
            background-color: #ddd;
            transition: background-color 0.3s ease;
        }

        .status-step.active {
            background-color: #4caf50; 
        }

        .status-step.completed {
            background-color: #4caf50; 
        }

        .status-step:last-child {
            width: 22%;
        }

        .status-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 14px;
            color: white;
        }

        .status-text.completed {
            color: #fff;
        }

        .status-text.active {
            color: #fff;
        }

        /* Connector line between steps */
        .status-step:not(:last-child):after {
            content: "";
            position: absolute;
            right: -30px;
            top: 50%;
            width: 30px;
            height: 2px;
            background-color: #ddd;
        }

        /* Styling for last status step */
        .status-step:last-child:after {
            display: none;
        }

        .status-bar > .status-step.active:after {
            background-color: #4caf50;
        }

        .status-bar > .status-step.completed:after {
            background-color: #4caf50;
        }
        
            button {
            background-color: red;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            font-size: 16px;
            border-radius: 5px;
            display: block;
            margin: 20px auto;
        }
        button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
      <center>
    <div class="status-container">
        <h2> Service Status</h2>
        

        <%    
        String a = (String) session.getAttribute("txt0");
        if (a != null) {
            session.setAttribute("txt0", a); 
        } else {
            response.sendRedirect("ureg.jsp");
        }
        
        if (a != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM sbooking WHERE uemail=?");
                ps.setString(1, a);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    boolean status1 = rs.getBoolean("status1");
                    boolean status2 = rs.getBoolean("status2");
                    boolean status3 = rs.getBoolean("status3");
                    boolean status4 = rs.getBoolean("status4");
                    boolean status5 = rs.getBoolean("status5");
        %>
        
        
      
        <div class="status-bar">
            <div class="status-step <% if(status1) { %> active <% } %> <% if(status1) { %> completed <% } %>">
                <div class="status-text <% if(status1) { %> completed <% } %>">Received</div>
            </div>
            <div class="status-step <% if(status2) { %> active <% } %> <% if(status2) { %> completed <% } %>">
                <div class="status-text <% if(status2) { %> completed <% } %>">Inspection</div>
            </div>
            <div class="status-step <% if(status3) { %> active <% } %> <% if(status3) { %> completed <% } %>">
                <div class="status-text <% if(status3) { %> completed <% } %>">Repairing</div>
            </div>
            <div class="status-step <% if(status4) { %> active <% } %> <% if(status4) { %> completed <% } %>">
                <div class="status-text <% if(status4) { %> completed <% } %>">Complete</div>
            </div>
            <div class="status-step <% if(status5) { %> active <% } %> <% if(status5) { %> completed <% } %>">
                <div class="status-text <% if(status5) { %> completed <% } %>">Payment</div>
            </div>
        </div>

        <% 
                } else {
                    out.println("No data found for this order.");
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        } else {
            out.println("Order number is missing.");
        }
        %>
        <form action="Upanel.jsp">
            <button>Back </button>
        </form>
    </div>
        </center>
</body>
</html>
