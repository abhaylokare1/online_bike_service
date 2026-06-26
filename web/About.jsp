<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Relationship With Customers</title>
    
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f8f8;
            color: #333;
              overflow-x: hidden;
        }

        .container {
            width: 80%;
            margin: auto;
            text-align: center;
            padding: 50px 0;
        }

        .subheading {
            color: #c47f5e;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 14px;
        }

        .heading {
            font-size: 28px;
            font-weight: bold;
            margin: 10px 0 30px;
        }

        .content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 50px; /* Increased space between content blocks */
            position: relative;
            transition: transform 0.3s ease;
            background: none; /* Removed background */
            box-shadow: none; /* Removed box shadow */
        }

        .image img {
            width: 100%;
            max-width: 400px;
            border-radius: 8px;
            transition: transform 0.3s ease; /* Smooth transition for rotation */
        }

        .content:hover .image img {
            transform: rotate(2deg); /* Rotate image by 2 degrees on hover */
        }

        .text {
            width: 50%;
            text-align: left;
            padding-left: 20px;
            transition: transform 0.3s ease;
        }

        .content:hover .text {
            transform: translateY(-10px); /* Hover effect only applied to text */
        }

        .text h2 {
            font-size: 24px;
            margin-bottom: 5px;
        }

        .number {
            font-size: 60px;
            color: rgba(200, 150, 150, 0.2);
            font-weight: bold;
            position: absolute;
            right: 10%;
            top: 50%;
            transform: translateY(-50%);
        }

        p {
            font-size: 16px;
            line-height: 1.5;
            color: #666;
        }

        /* Zigzag Layout: alternating image/text positioning */
        .content:nth-child(even) .image {
            order: 2;
        }

        .content:nth-child(even) .text {
            order: 1;
            padding-left: 0;
            padding-right: 20px;
            text-align: right;
        }

      
        
        .btn {
  padding: 0.75rem 1.5rem;
  font-size: 1rem;
  color: #ffffff;
  background-color:  #da042a;
  outline: none;
  border: none;
  border-radius: 5px;
  transition: 0.3s;
  cursor: pointer;
}

.btn:hover {
  background-color:  #c00427;
}
    </style>
</head>
<body>

<%    
    String a = (String) session.getAttribute("txt0");
    if (a != null) {
        session.setAttribute("txt0", a); 
    } else {
        response.sendRedirect("ureg.jsp");
    }
%>

<header class="header">
     
</header>    

<section class="container">
    <h4 class="subheading">Serviceforce</h4>
    <h1 class="heading">Relationship With Customers</h1>

    <div class="content">
        <div class="image">
            <img src="imags/img45.jpg" alt="Person holding a helmet with a bike in the background">
        </div>
        <div class="text">
            <h2>Ethical Bonding</h2>
            <span class="number">01</span>
            <p>
                Ethics are the groundwork of every business. Money can help you buy the marketing strategies. Their implementation is what drives your trade due to the trust built with customers.
            </p>
        </div>
    </div><br><br><br><br>

    <div class="content">
        <div class="image">
            <img src="imags/img43.jpg" alt="Person holding a helmet with a bike in the background">
        </div>
        <div class="text">
            <h2>Quality Service</h2>
            <span class="number">02</span>
            <p>
                Delivering quality service is paramount in establishing long-term relationships with customers. When customers know that your services are reliable, they are more likely to return.
            </p>
        </div>
    </div><br><br><br><br>

    <div class="content">
        <div class="image">
            <img src="imags/img40.jpg" alt="Person holding a helmet with a bike in the background">
        </div>
        <div class="text">
            <h2>Environment</h2>
            <span class="number">03</span>
            <p>
                We embellish our efforts to care for the community and the environment as well as your two-wheelers.
            </p>
        </div>
    </div><br><br><br><br>

    <div class="content">
        <div class="image">
            <img src="imags/img42.jpg" alt="Person holding a helmet with a bike in the background">
        </div>
        <div class="text">
            <h2>Customer Satisfaction</h2>
            <span class="number">04</span>
            <p>
                Providing excellent service and meeting customer expectations is crucial. A satisfied customer is more likely to return and recommend your services to others.
            </p>
        </div>
    </div><br><br><br><br>

    <div class="content">
        <div class="image">
            <img src="imags/img44.jpg" alt="Person holding a helmet with a bike in the background">
        </div>
        <div class="text">
            <h2>Consistent Communication</h2>
            <span class="number">05</span>
            <p>
                Maintaining open lines of communication with customers creates trust and ensures that issues are addressed in a timely manner, leading to a positive experience.
            </p>
        </div>
    </div>
    
    <center><form action="Upanel.jsp"><button class="btn">Home </button></form></center>
</section>
</body>
</html>
