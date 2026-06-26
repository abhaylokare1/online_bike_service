<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Panel</title>
        <style>
            body {
                margin: 0;
                font-family: Arial, sans-serif;

            }

            table {
                font-family: arial, sans-serif;
                border-collapse: collapse;
                width: 80%;

            }

            td, th {
                border: 1px solid #000;
                text-align: left;
                padding: 8px;

            }

            tr:nth-child(even) {
                background-color: #ffffff;
            }

            tr:nth-child(odd) {
                background-color: #f2f2f2;
            }

            th:nth-child(odd) {
                background-color: #99ccff;
            }


            th:nth-child(even) {
                background-color:#99ccff;
            }



        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    </head>
    <body>


        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                PreparedStatement ps = con.prepareStatement("select * from ufeedback  ");
                ResultSet rs = ps.executeQuery();
        %>
    <center><h1> User's FeedBacks</h1>
    </center>    <table border='1' style='border-collapse: collapse; width: 100%; text-align: left;'>
        <tr>
            <th>No</th>
            <th>Client Name</th>
            <th>Client email</th>
            <th>Client rating</th>
            <th>Client feedback</th>
            <th>Client recommend To Other </th>

        </tr>
        <%
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("fid")%></td>
            <td><%= rs.getString("uname")%></td>
            <td><%= rs.getString("uemail")%></td>
            <td><%= rs.getString("urating")%></td>
            <td><%= rs.getString("ufeedback")%></td>
            <td><%= rs.getString("usrecommend")%></td>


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

</body>
</html>












