<%-- 
    Document   : Editdoorstep
    Created on : 8 Jan, 2025, 8:13:35 PM
    Author     : gaykwad
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Suit</title>
         <%    
          String a = (String) session.getAttribute("txt0");
  if (a!= null) {
        session.setAttribute("txt0", a); 
        } else {
           response.sendRedirect("ulogincode.jsp");
        }
      %>
        <style>
            table {
                width: 60%;
                border-collapse: collapse;
                margin: 20px 0;
            }
            table, th, td {
                border: 1px solid black;
            }
            th, td {
                padding: 10px;
                text-align: center;
            }
            td input {
                width: 100%;
            }
            /* Styling for the small button */
            input[type="submit"] {
                padding: 5px 10px; /* Reduced padding */
                font-size: 12px; /* Smaller text size */
                width: auto; /* Adjust width automatically */
                background: linear-gradient(45deg, #00004d, #000066, #000099); /* Gradient background */
                color: white; /* Text color */
                border: none; /* Remove border */
                border-radius: 5px; /* Rounded corners */
                cursor: pointer; /* Pointer cursor on hover */
                transition: background 0.3s ease; /* Smooth transition */
            }

            /* Hover effect */
            input[type="submit"]:hover {
                background: linear-gradient(45deg, #000099, #000066, #00004d); /* Inverse gradient effect on hover */
            }
        </style>
    </head>
    <body>
        <h1>Edit Doorstep Services</h1>
        <%
            // Get the 'id' parameter from the request
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr); 

                    Class.forName("com.mysql.cj.jdbc.Driver");
                    try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345")) {
                        // Prepare and execute the query securely using placeholders
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM ahpickupdroop WHERE id = ?");
                        ps.setInt(1, id);
                        ResultSet rs = ps.executeQuery();

                        if (rs.next()) {
        %>
                            <form action='SHU-pickup.jsp' method='post'>
                                <table>
                                    <tr>
                                        <th>ID</th>
                                        <th>Name (Service)</th>
                                        <th>Price</th>
                                    </tr>
                                    <tr>
                                        <td><input type="text" id="t1" name="t1" value="<%= rs.getInt("id") %>" readonly></td>
                                        <td><input type="text" id="t2" name="t2" value="<%= rs.getString("services") %>"></td>
                                        <td><input type="text" id="t3" name="t3" value="<%= rs.getInt("rate") %>"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" style="text-align: center;">
                                            <input type="submit" value="Update">
                                        </td>
                                    </tr>
                                </table>
                            </form>
        <%
                        } else {
                            out.println("<h3>No record found for the provided ID: " + id + "</h3>");
                        }
                    }
                } catch (NumberFormatException e) {
                    out.println("<h3>Invalid ID format. Please provide a valid numeric ID.</h3>");
                } catch (Exception e) {
                    out.println("<h3>Error: " + e.getMessage() + "</h3>");
                }
            } else {
                out.println("<h3>Missing or invalid 'id' parameter.</h3>");
            }
        %>
    </body>
</html>
