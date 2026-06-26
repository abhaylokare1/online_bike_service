<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Page</title>
    <style>
        /* General page styles */
        body {
            font-family: Franklin Gothic Medium, Arial Narrow;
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
            z-index: -1; /* Ensure it's behind the registration form */
        }

        /* Container for the registration form */
        .container {
           
         background: rgba(255, 255, 255, 0.7); /*   Semi-transparent white background */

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

        input[type="text"],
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

        input[type="submit"] {
            background-color: #007BFF;
            color: white;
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

    <!-- Registration Form -->
    <div class="container">
        <h2>Register</h2>
        <form method="post" action="uregcode.jsp">
            <label for="txt1">Username:</label>
            <input type="text" id="txt1" name="txt1" required>

            <label for="txt2">Email:</label>
            <input type="email" id="txt2" name="txt2" required>

            <label for="txt3">Phone Number:</label>
            <input type="text" id="txt3" name="txt3" required maxlength="10" minlength="10">

            <label for="txt4">Password:</label>
            <input type="password" id="txt4" name="txt4" required maxlength="6" minlength="6">

            <input type="submit" value="Register">
        </form>

        <div class="form-toggle">
            <p>Already have an account? <a href="ulogincode.jsp">Login here</a></p>
        </div>
    </div>

</body>
</html>
