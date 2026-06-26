<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You - Bike Showroom</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background: linear-gradient(to right, #003366, #3399FF); 
            color: white;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
        }

     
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

      
        a {
            color: white;
            text-decoration: none;
            font-size: 20px;
            font-weight: bold;
            background-color: #004C99; 
            padding: 12px 30px;
            border-radius: 5px;
            margin: 0 15px;
            display: inline-block;
            transition: background-color 0.3s ease-in-out, transform 0.3s ease-in-out;
            margin-top: 20px;
        }

        a:hover {
            background-color: black;
            transform: scale(1.1);
        }

       
        #feedbackToggle {
            display: none;
        }
      #feedbackToggle:checked + .search-box {
            opacity: 1;
            transform: translateY(0); 
        }
  .input-field {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            background-color: rgba(255, 255, 255, 0.6); 
            transition: border-color 0.3s ease, background-color 0.3s ease;
        }

  .input-field:focus {
            border-color: #004C99;
            background-color: rgba(255, 255, 255, 0.8); 
            outline: none;
        }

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

 .loading {
            display: none;
            margin-top: 20px;
            font-size: 18px;
            color: #388E3C;
            font-weight: bold;
        }
        .button{
            background-color: red;
            padding: 20px;
        }
    </style>
</head>
<body>
    <h1>Thank You!</h1>
    <h4>We appreciate your visit to our services. If you have any feedback or questions, feel free to contact us.</h4>
    
     <div>
        <a href="Ufeedbackcode1.jsp">Feedback</a>
        <a href="Ubill.jsp">Check Bill</a>
        <a href="Upanel.jsp">Back To Home</a>
        <br><br>
        <a id="payment-btn" type="Payment">Pay Now</a>
   
        <a id="cod" type="cod">Cash on Delivery</a>
    </div>


    
</body>
</html>
