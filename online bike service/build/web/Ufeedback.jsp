<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Online Bike Service</title>
  <link rel="stylesheet" href="Upanel.css" />
  <style>
    
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Arial', sans-serif;
      background-color:#e6ffff;
      display: flex;
      flex-direction: column;
      justify-content: flex-start;
      align-items: center;
      min-height: 100vh;
    }

    .container {
      width: 500px; 
      padding: 20px;
      background: transparent;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      margin-top: 20px;
    }

    h1 {
      text-align: center;
      color: #333;
      font-size: 1.8rem; 
    }

    p {
      text-align: center;
      color: #777;
      font-size: 0.9rem; 
      margin-bottom: 15px;
    }

    
    .form-group {
      margin-bottom: 15px; 
    }

    label {
      display: block;
      font-weight: bold;
      color: #333;
      margin-bottom: 5px;
    }

    input[type="text"], input[type="email"], select, textarea {
      width: 100%;
      padding: 8px; 
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 0.9rem; 
    }

    textarea {
      resize: vertical;
      height: 80px;
    }

    input[type="radio"] {
      margin-right: 10px;
    }

   
    .button-container {
      display: flex;
      justify-content: space-between;
      gap: 10px;
      margin-top: 15px;
    }

   
    button {
      width: 48%; 
      padding: 10px; 
      font-size: 1rem; 
      color: white;
      background-color: #007BFF;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    button:hover {
      background-color: #45a049;
    }

    button:active {
      background-color: #3e8e41;
    }

    /* Specific button hover effects */
    button.submit-btn:hover {
      background-color: #0056b3;
    }

    button.submit-btn:active {
      background-color: #3e8e41;
    }

    button.submit--btn:hover {
      background-color: #0056b3;
    }

    button.submit--btn:active {
      background-color: #3e8e41;
    }

    
    .hea-der {
  padding-block: 5rem;
  background-image: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)),
    url("imags/img28.jpg");
  background-size: cover;
  background-position: center center;
  background-repeat: no-repeat;
}
    .hea-der {
      width: 100%;
      background-color: #333;
      padding: 10px 0;
    }

    .nav__bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0 20px;
    }

    .nav__menu__btn i {
      font-size: 24px;
      color: white;
    }

    .nav__links {
      list-style: none;
      display: flex;
      gap: 20px;
    }

    .nav__links li a {
      text-decoration: none;
      color: white;
      font-size: 1rem;
    }

    /* Footer */
    .footer {
      background-color: #333;
      color: white;
      padding: 30px 20px;
      width: 100%;
      bottom: 0;
    }

    .footer__bar {
      text-align: center;
      padding: 10px;
      background-color: #222;
      color: white;
    }

    .footer__links a {
      text-decoration: none;
      color: white;
      display: block;
      margin: 5px 0;
    }

  </style>
</head>
<body>

  <!-- Header and Navigation -->
  <header class="hea-der">
    <nav>
      <div class="nav__bar">
        <div class="nav__menu__btn" id="menu-btn">
          <i class="ri-menu-3-line"></i>
        </div>
      </div>

      <ul class="nav__links" id="nav-links">
        <li><a href="Upanel.jsp">HOME</a></li>
        <li><a href="Upanel.jsp">ABOUT</a></li>
        <li><a href="uservices.jsp">SERVICE</a></li>
        <li><a href="Upanel.jsp">PRICE</a></li>
        <li><a href="Ufeedback.jsp">FEEDBACK</a></li>
        
      </ul>
    </nav>
    <div class="section__container header__container" id="home">
      <div class="header__content">
        <h1>Please give the feedback</h1>
      </div>
    </div>
  </header>

  
  <div class="container">
    <h1>Bike Service Feedback Form</h1>
    <p>Please provide your feedback to help us improve our service.</p>
    
    
    <form action="UfeedbackInsert.jsp">
        
        
      <div class="form-group">
        <label for="name">Name:</label>
        <input type="text" id="name" name="txt1" required placeholder="Enter your name">
      </div>


      <div class="form-group">
        <label for="serviceRating">Service Rating:</label>
        <select id="serviceRating" name="txt3" required>
          <option value="" disabled selected>Select rating</option>
          <option value="1- Poor">1 - Poor</option>
          <option value="2- Fair">2 - Fair</option>
          <option value="3- Good">3 - Good</option>
          <option value="4- Very Good">4 - Very Good</option>
          <option value="5- Excellent">5 - Excellent</option>
        </select>
      </div>

      <div class="form-group">
        <label for="feedback">Feedback:</label>
        <textarea id="feedback" name="txt4" rows="4" required placeholder="Share your experience..."></textarea>
      </div>

      <div class="form-group">
        <label for="recommend">Would you recommend our service to others?</label>
        <input type="radio" id="yes" name="txt5" value="yes" required>
        <label for="yes">Yes</label>
        <input type="radio" id="no" name="txt5" value="no" required>
        <label for="no">No</label>
      </div>

      
      <div class="button-container">
          
             
          
        <button type="button" class="submit--btn" onclick="window.location.href='Upanel.jsp';">Back Home</button>
         <button type="submit" class="submit-btn">Submit Feedback</button>
      </div>
    </form>
  </div>

  
  <footer class="footer">
    <div class="section__container subscribe__container">
      <div class="subscribe__content">
        <p class="section__subheader">OUR NEWSLETTER</p>
        <h2 class="section__header"></h2>
        <p class="section__description">
          Subscribe to our newsletter and receive exclusive content, expert
          insights, and special offers delivered directly to your inbox.
        </p>
      </div>
    </div>

    <div class="section__container footer__container">
      <div class="footer__col">
        <p class="section__description">
          With a rich legacy spanning 25 years, our commitment to excellence
          in bike servicing is unwavering.
        </p>
        <ul class="footer__socials">
          <li><a href="https://www.facebook.com"><i class="ri-facebook-fill"></i></a></li>
          <li><a href="https://www.apnamechanic.com/services/"><i class="ri-google-fill"></i></a></li>
          <li><a href="https://www.instagram.com/rx100.soham__96k?igsh=ajF0MXRqYzZweWNt"><i class="ri-instagram-line"></i></a></li>
          <li><a href="https://youtu.be/Dl5evmiQugY?si=G8j4KfG7PKZ6rE_y"><i class="ri-youtube-line"></i></a></li>
        </ul>
      </div>

      <div class="footer__col">
        <h4>Our Services</h4>
        <ul class="footer__links">
          <li><a href="#">Skilled Mechanics</a></li>
          <li><a href="#">Routine Maintenance</a></li>
          <li><a href="#">Customized Solutions</a></li>
          <li><a href="#">Competitive Pricing</a></li>
          <li><a href="#">Satisfaction Guaranteed</a></li>
        </ul>
      </div>

      <div class="footer__col">
        <h4>Contact Info</h4>
        <ul class="footer__links">
          <li><p>Phone: <span>+91 7447742882</span></p></li>
          <li><p>Email: <span>info@bikeserving.com</span></p></li>
      </div>
        
        