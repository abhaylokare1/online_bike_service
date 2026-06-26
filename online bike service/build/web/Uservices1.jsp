<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link
      href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.css"
    />
    <link rel="stylesheet" href="Upanel.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
     <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6ffff;
         
        }
        
       

.service-container {
  justify-content: center;
}

.service-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
}


.total{
    justify-content: center;
    border-bottom-color: black;
}
      




.form-container {
  max-width: 600px;
  margin: 50px auto;
  background: transparent;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

h1 {
  text-align: center;
  color: #333;
}

label {
  display: block;
  margin-top: 15px;
  font-weight: bold;
  color: #555;
}

input, select, textarea, button {
  width: 100%;
  padding: 10px;
  margin-top: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

button {
  background-color: #007BFF;
  color: white;
  border: none;
  cursor: pointer;
  margin-top: 20px;
}

button:hover {
  background-color: #0056b3;
}

textarea {
  resize: none;
}

input[type="date"] {
  padding: 10px;
  border-radius: 4px;
  border: 1px solid #ccc;
  box-sizing: border-box;
}

        


    </style>

    <title>OnlineBikeServing</title>
    
    
    
               <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT charge FROM offer WHERE id = 1");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        int totalCount = rs.getInt("charge"); 
%>       
  
     <script>
        function calculateTotal() {
            let total = +<%= totalCount %>;
            let selectedServices = [];
            const checkboxes = document.querySelectorAll('input[type="checkbox"]');
            checkboxes.forEach(function(checkbox) {
                if (checkbox.checked) {
                    
                    total += parseFloat(checkbox.getAttribute('data-price'));
                    selectedServices.push(checkbox.name);
                }
            });

            document.getElementById('totalPrice').innerText = "Total Price: Rs:-" + total;

            
            document.getElementById('selectedServices').value = selectedServices.join(", ");
            document.getElementById('total').value = total;
        }
    </script>
 
    
       <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
    
  </head>
  <body>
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
          <li><a href="Ufeedbackcode1.jsp">FEEDBACK</a></li>
       
        </ul>
      </nav>
         <div class="section__container header__container" id="home">
        <div class="header__content">
          <h1>We Are Qualified & Professional</h1>
          <div class="header__btn">
            
          </div>
        </div>
      </div>
    </header>
      
      
      

      
      <form action="Uservicescode1.jsp" method="post">
        <div class="service-container">
            <table class="service-table">
                <thead>
                    <tr>
                        <th>Select</th>
                        <th>Service</th>
                        <th>Price</th>
                    </tr>
                </thead>
                <tbody>
                    
                    <%
                    try {
                        
                      Class.forName("com.mysql.cj.jdbc.Driver");
                     Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
                     PreparedStatement ps = con.prepareStatement("select * from ahdoorstep ");
                     ResultSet rs = ps.executeQuery();
                      while (rs.next()) {
                     String sName = rs.getString("services");
                            int sPrice = rs.getInt("rate");
                    %>
                    
                    
   <tr>
   <td><input type="checkbox" name="<%= sName %>" data-price="<%= sPrice %>" onclick="calculateTotal()"></td>
    <td><label for="<%= sName %>"><%= sName %></label></td>
    <td>Rs <%= sPrice %></td>
 </tr>
                    <%
                        }
                       
                        rs.close();
                        ps.close();
                        con.close();
                    } 
                catch (Exception e) 
                     {
                        out.println("Error: " + e.getMessage());
                      }
                    %>
                    
                </tbody>
            </table>
                    
                    
                    
                                   <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT charge FROM offer WHERE id = 1");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        int totalCount = rs.getInt("charge"); 
%>    
                    
            <div class="total">
                <center>
                    <h1><div id="totalPrice">Total Price: Rs 0</div></h1>
                    (+<%= totalCount %> door step charges)
                </center>
            </div>

            <input type="hidden" id="selectedServices" name="txt9" value="">
            <input type="hidden" id="total" name="txt10" value="0">
        </div>
    
                    
                <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>       
                    
                    
                    
                    
      
<div class="form-container">
  <h1>Bike Service Form</h1><br>
  <h2>SILVER PACKAGE </h2>
 
    
    <label for="brand">Select Brand:</label>
    <select id="brand" name="txt1" required>
      <option value="" disabled selected>Select your brand</option>
      <option value="TVS">TVS</option>
      <option value="Honda">Honda</option>
      <option value="Yamaha">Yamaha</option>
      <option value="Suzuki">Suzuki</option>
      <option value="Royal Enfield">Royal Enfield</option>
    </select>
    
    <label for="services">Select Services Type:</label>
    <select id="services" name="txt2" required>
        <option value="Doorstep">Doorstep</option>
    </select>
    
    <label for="vehicle-number">Vehicle Number:</label>
    <input type="text" id="vehicle-number" name="txt3" placeholder="MH13EL****" required minlength="10" maxlength="10">
    
    <label for="daily-use">Daily Use:</label>
    <select id="daily-use" name="txt4" required>
        <option value="" disabled selected>daily-use</option>
      <option value="Yes">Yes</option>
      <option value="No">No</option>
    </select>
    
    <label for="fuel-type">Fuel Type:</label>
    <select id="fuel-type" name="txt5" required>
      <option value="" disabled selected>Select fuel type</option>
      <option value="Petrol">Petrol</option>
      <option value="Electric bike">Electric bike</option>
    </select>
    
    <label for="service-date">Preferred Service Date:</label>
    <input type="date" id="service-date" name="txt6" required>
    
    
    <label for="Contact no">Contact no</label>
    <input type="contact" name="txt8" placeholder="+91" rows="3" required minlength="10" maxlength="10"></textarea>
    
    <label for="address">Address:</label>
    <textarea id="address" name="txt7" placeholder="Enter your address" rows="3" required></textarea>

    <!-- Added Date Section -->
    

    <button type="submit">Submit</button>

</div>
      
      </form>  
      
  

    <footer class="footer">
      <div class="section__container subscribe__container">
        <div class="subscribe__content">
          <p class="section__subheader">OUR NEWSLETTER</p>
          <h2 class="section__header">Subscribe To Our Newsletter</h2>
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
            <li>
              <a href="https://www.facebook.com"><i class="ri-facebook-fill"></i></a>
            </li>
            <li>
              <a href="https://www.apnamechanic.com/services/"><i class="ri-google-fill"></i></a>
            </li>
            <li>
              <a href="https://www.instagram.com/rx100.soham__96k?igsh=ajF0MXRqYzZweWNt"><i class="ri-instagram-line"></i></a>
            </li>
            <li>
              <a href="https://youtu.be/Dl5evmiQugY?si=G8j4KfG7PKZ6rE_y"><i class="ri-youtube-line"></i></a>
            </li>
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
            <li>
              <p>
                Experience the magic of a rejuvenated ride as we pamper your bike
                with precision care
              </p>
            </li>
            <li>
              <p>Phone: <span>+91 7447742882</span></p>
            </li>
            <li>
              <p>Email: <span>info@bikeserving.com</span></p>
            </li>
          </ul>
        </div>
      </div>
    </footer>
    <div class="footer__bar">
     Thank you !!!
    </div>


  </body>
  
  

<script>
  
</script>


</html>
