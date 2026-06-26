<%-- 
    Document   : Ufeedbackcode2
    Created on : 26 Jan, 2025, 9:31:35 AM
    Author     : gaykwad
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You - Bike Showroom</title>
    <style>
        /* General Body Styling */
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background: linear-gradient(to right, #003366, #3399FF); /* Navy Blue Gradient */
            color: white;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
        }

        /* Main Header Styling */
        h1 {
            font-size: 48px;
            font-weight: bold;
            color: white;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
            margin-bottom: 20px;
            opacity: 0;
            animation: fadeIn 2s forwards;
        }

        h4 {
            font-size: 20px;
            font-weight: 400;
            margin-bottom: 30px;
            opacity: 0;
            animation: fadeIn 2s 1s forwards;
        }

        /* Hyperlink Styles */
        a {
            color: white;
            text-decoration: none;
            font-size: 20px;
            font-weight: bold;
            background-color: #004C99; /* Navy Blue */
            padding: 12px 30px;
            border-radius: 5px;
            margin: 0 15px;
            display: inline-block;
            transition: background-color 0.3s ease-in-out, transform 0.3s ease-in-out;
            margin-top: 20px;
        }

        a:hover {
            background-color: #388E3C;
            transform: scale(1.1);
        }

        /* Box Container for Input Fields */
        .search-box {
            margin-top: 50px;
            background-color: rgba(255, 255, 255, 0.7); /* Slightly transparent background */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
            width: 90%;
            max-width: 400px;
            opacity: 0;
            animation: fadeIn 1s 1s forwards;
        }

        /* Input Field Styles */
        .input-field {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            background-color: rgba(255, 255, 255, 0.6); /* Light transparent background */
            transition: border-color 0.1s ease, background-color 0.1s ease;
        }

        .input-field:focus {
            border-color: #004C99; /* Navy Blue */
            background-color: rgba(255, 255, 255, 0.8); /* Slightly less transparent on focus */
            outline: none;
        }

        /* Search Button Styles */
        .search-btn {
            padding: 12px 30px;
            font-size: 18px;
            font-weight: bold;
            background-color: #004C99; /* Navy Blue */
            border: none;
            border-radius: 25px;
            color: white;
            margin-top: 15px;
            cursor: pointer;
            transition: background-color 0.1s ease;
        }

        .search-btn:hover {
            background-color: #388E3C;
            transform: scale(1.1);
        }

        /* Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Loading Animation (Simulating Search) */
        .loading {
            display: none;
            margin-top: 20px;
            font-size: 18px;
            color: #388E3C;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1>Thank You!</h1>
    <h2>YOUR BIKE IS NOT TO YET READY PLEASE WAIT </h2>
    <div>
        <a href="Ufeedbackcode1.jsp">Feedback</a>
        <a href="http://www.example.com/page2">Check Bill</a>
        <a href="Upanel.jsp">Back To Home</a>
    </div>


  
</body>
</html>

