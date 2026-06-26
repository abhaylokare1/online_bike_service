<%@ page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*, javax.servlet.*, javax.servlet.http.*" session="true" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <style>
        /* General page styles */
        body {
            font-family: Segoe UI, Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('imags/img11.jpg') no-repeat center center fixed;
            background-size: cover; /* Background image will cover the entire viewport */
            background-attachment: fixed;
        }

        /* Apply blur effect to the background */
        .background-blur {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('imags/img11.jpg') no-repeat center center fixed;
            background-size: cover;
            filter: blur(8px); /* Add the blur effect */
            z-index: -1; /* Ensure it's behind the login form */
        }

        /* Container for the login form */
        .container {
            background: rgba(255, 255, 255, 0.7); /* Semi-transparent white background */
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
            box-sizing: border-box;
            z-index: 1; /* Ensure it stays in front of the blurred background */
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        label {
            font-size: 14px;
            color: #333;
            display: block;
            margin-bottom: 5px;
        }

        input[type="email"],
        input[type="password"],
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        
        input[type="email"]{
            font-family: Segoe UI, Tahoma, Geneva, Verdana, sans-serif;        
        
        }
        
        input[type="submit"] {
            background-color: #007BFF;
            color: white;
            font-family: Segoe UI, Tahoma, Geneva, Verdana, sans-serif;
            border: none;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .error {
            color: red;
            font-size: 12px;
            margin-top: -10px;
            margin-bottom: 10px;
        }

        .form-toggle {
            text-align: center;
            margin-top: 15px;
        }

        .form-toggle a {
            color: #007BFF;
            text-decoration: none;
        }

        .form-toggle a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="background-blur"></div> <!-- Background with blur -->

    <%
        String emailError = null;
        String passwordError = null;

        String a = request.getParameter("txt1");
        String b = request.getParameter("txt2");
        session.setAttribute("txt0", a);

        if (a != null && b != null && a.equals("admin@gmail.com") && b.equals("Admin")) {
            response.sendRedirect("Apanel.jsp");
            return;
        }

        if (a != null && b != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM ureg WHERE uemail = ?");
                ps.setString(1, a);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String c = rs.getString("uemail");
                    String d = rs.getString("upass");
                    if (a.equals(c) && b.equals(d)) {
                        response.sendRedirect("Upanel.jsp");
                        return;
                    } else {
                        passwordError = "Incorrect password. Please try again.";
                    }
                } else {
                    emailError = "Email not found. Please register.";
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                emailError = "An error occurred. Please try again later.";
            }
        }
    %>

    <!-- Login Form -->
    <div class="container">
        <h2>Login</h2>
        <form method="post">
            <label for="txt1">Email:</label>
            <input type="email" id="txt1" name="txt1" value="<%= a != null ? a : "" %>" required>
            <% if (emailError != null) { %>
                <div class="error"><%= emailError %></div>
            <% } %>

            <label for="txt2">Password:</label>
            <input type="password" id="txt2" name="txt2" required>
            <% if (passwordError != null) { %>
                <div class="error"><%= passwordError %></div>
            <% } %>

            <input type="submit" value="Login">
        </form>

        <div class="form-toggle">
            <p>Don't have an account? <a href="ureg.jsp">Register here</a></p>
        </div>
    </div>

</body>
</html>
