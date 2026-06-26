<!DOCTYPE html>
<%@page import="java.sql.*"%>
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
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="Upanel.css" />
    <title>OnlineBikeServing</title>
  </head>
  <body>
      <%    
          String a = (String) session.getAttribute("txt0");
  if (a!= null) {
        session.setAttribute("txt0", a); 
        } else {
           response.sendRedirect("ulogincode.jsp");
        }
      %> 

    
    <header class="header">
      <nav class="navba-r">
        <div class="nav_1_bar">
         
          <div class="nav__menu__btn" id="menu-btn">
            <i class="ri-menu-3-line"></i>
          </div>
        </div>
          
          
        <ul class="nav__links" id="nav-links">
            
         <ul class="nav-links">
            <li><a href="#Home">Home</a></li>
            <li><a href="#About">About</a></li>
            <li><a href="#Services">Services</a></li>
            <li><a href="#price">Price</a></li>
        
          
           </ul>

        </ul>
          <div class="toggle-btn" onclick="toggleSidebar()">
            <img src="imags/img41.jpg" alt="Profile Image">
        </div>
      </nav>
          
          
          
    
        
        
        <div id="sidebar" class="sidebar">
<!--        <a href="javascript:void(0)" class="close-btn" onclick="closeSidebar()">×</a>-->
<strong style="color: white; font-size: 13px;"><center><%= a%></center><br><br>
         <a href="About.jsp"><i class="fa fa-user"></i>&nbsp&nbsp;About us</a>
         <a href="UStatus.jsp"><i class="fa fa-clock-o"></i>&nbsp&nbsp; Status</a>
        <a href="Ufeedbackcode1.jsp"><i class="fa fa-edit"></i>&nbsp&nbsp; Feedback</a>
        <a href="UOrderdetail.jsp"><i class="fa fa-cart-arrow-down"></i>&nbsp&nbsp; Order Details</a>
        <a href="UCanclebooking.jsp"><i class="fa fa-times"></i>&nbsp&nbsp;Cancel Booking</a>
        <a href="Ubill.jsp"><i class="fa fa-file"></i>&nbsp&nbsp;Receipt</a>
        <a href="logout.jsp"><i class="fa fa-power-off"></i>&nbsp&nbsp; Logout</a>
         
        </strong>
    </div>
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
      <div class="section__container header__container" id="Home">
        <div class="header__content">
          <h1>We Are Qualified & Professional</h1>
          <div class="header__btn">
            
          </div>
        </div>
      </div>
    </header>

    <section class="banner__container">
      <div class="banner__card">
        <h4>Satisfaction Guaranteed or Your Dent Back.</h4>
      </div>
      <div class="banner__card">
        <h4>Caring For Your bike The Way You Would.</h4>
      </div>
      <div class="banner__image">
        <img src="imags/img16.jpg" alt="banner" />
      </div>
    </section>

    <section class="section__container experience__container" id="About">
      <div class="experience__image">
        <img src="imags/img17.jpg" alt="experience" />
      </div>
      <div class="experience__content">
        <p class="section__subheader">WHO WE ARE</p>
        <h2 class="section__header">
          We Have 25 Years Of Experience In This Field
        </h2>
        <p class="section__description">
          With a rich legacy spanning 25 years, our commitment to excellence in
          bike servicing is unwavering. Our seasoned team brings a wealth of
          experience to ensure your vehicle receives top-notch care. Trust in
          our expertise to keep your bike running smoothly and safely.
        </p>
        <form action="About.jsp">
            <button class="btn">Read More</button></form>
      </div>
    </section>

    <section class="service" id="service">
      <div class="section__container service__container">
        <p class="section__subheader">WHY CHOOSE US</p>
        <h2 class="section__header">Great bike Service</h2>
        <p class="section__description">
          Trust us to keep your automobile running smoothly and reliably.
        </p>
        <div class="service__grid">
          <div class="service__card">
            <img src="imags/img18.jpg" alt="service" />
            <h4>Aligned Wheel</h4>
            <p>
              Experience smoother rides and extended tire life with our wheel
              alignment service.
            </p>
          </div>
          <div class="service__card">
            <img src="imags/img19.jpg" alt="service" />
            <h4>Electrical system</h4>
            <p>
              Elevate bike's electrical system to peak performance with our
              specialized expertise.
            </p>
          </div>
          <div class="service__card">
            <img src="imags/img20.jpg" alt="service" />
            <h4>System Service</h4>
            <p>
              We utilize cutting-edge diagnostics and techniques to ensure
              optimal condition.
            </p>
          </div>
          <div class="service__card">
            <img src="imags/img22.jpg" alt="service" />
            <h4>Engine Diagnostics</h4>
            <p>
              Unlock the secrets of your bike's performance with state-of-the-art
              diagnostic services.
            </p>
          </div>
        </div>
      </div>
        
         
    </section>
      
   
    <section class="customisation" id="Services">
      <div class="section__container customisation__container">
        <p class="section__subheader">OUR CUSTOMISATION</p>
        <h2 class="section__header">
         Bike Serving Matched with Great Workmanship
        </h2>
        <p class="section__description">
          Our dedicated team of skilled technicians and mechanics takes pride in
          delivering top-tier servicing for your beloved vehicle.
    </p>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("SELECT COUNT(vno) AS total_count FROM cbooking;");
    ResultSet rs = ps.executeQuery();
   if (rs.next()) {
        int totalCount = rs.getInt("total_count");
%>

        <div class="customisation__grid">
                     <div class="customisation__card">
<!--            <h4>0</h4>
            <p>Transparency</p>-->
          </div>
          <div class="customisation__card">
              <!-- Display the count dynamically -->
              <h4><%= totalCount %>+</h4>
              <p>Done Projects</p>
                </div>
              
              <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

 
   
          
          <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT COUNT(vno) AS total_count FROM sbooking;");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        int totalCount = rs.getInt("total_count"); 
%>
    
          
          <div class="customisation__card">
            <h4><%= totalCount %>+</h4>
           <p>Total Projects</p>
          </div>
                        <div class="customisation__card">
<!--            <h4>0</h4>-->
<!--            <p>Done Projects</p>-->
          </div>

<%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

        </div>
      </div>
    </section>
          



        



<!--Cards-->
    <section class="section__container price__container" id="price">
      <p class="section__subheader">BEST PACKAGES</p>
      <h2 class="section__header">Our Pricing Plans</h2>
      
      
                 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT offername ,discharge   FROM offer WHERE id = 1");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        String offer =rs.getString("offername");
          int discount=rs.getInt("discharge");
        
%>
      
       <div class="marqueetag">
           <marquee><%=offer%> Offer and get Flate <%=discount%>% Discount Please Note: Our payment method is currently OFFLINE Only</marquee>
   
</div>

       <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%> 
      <p class="section__description">
         
 We offer a range of affordable and flexible pricing options.
      </p>
      
      
        
      

           <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT charge FROM offer WHERE id = 1");
    ResultSet rs = ps.executeQuery();
    
     PreparedStatement ps1 = con.prepareStatement("SELECT Oprice FROM offer WHERE id = 1");
    ResultSet rs1 = ps1.executeQuery();

    if (rs.next()&& rs1.next()) {
        int totalCount = rs.getInt("charge"); 
        int oprice=rs1.getInt("Oprice");
%>

  
      
      
 <div class="price__grid">
        <div class="price__card">
            <h5>SILVER PACKAGE </h5>
          <h2>DoorStep Service</h2>
          <h6>charges @</h6>
          <h3><sup>Rs</sup><del><%= oprice %></del>&nbsp;&nbsp;<sup>Rs</sup><span><%= totalCount %></span></h3>
          
       <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>   
          
          
          
              <%    
                  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
   ResultSet rs = ps.executeQuery();
%>
      
          <div class="data">
         <table>
          <tr>
           <th>Services</th>
          <th>Charge</th>
           </tr>
                  
                   <%
        while (rs.next()) {
        %>
  
        
        <tr>

            <td><%= rs.getString("services") %></td> 
                        <td><%= rs.getInt("rate") %></td>
        </tr>
        <%
        }
        %>
        
       </table>
          </div>
        <a href="Uservices1.jsp"><button class="btn">Go Basic</button> </a>
           
        </div>
 
        <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->



           <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT charge FROM offer WHERE id = 2");
    ResultSet rs = ps.executeQuery();
    
     PreparedStatement ps1 = con.prepareStatement("SELECT Oprice FROM offer WHERE id = 2");
    ResultSet rs1 = ps1.executeQuery();

    if (rs.next()&& rs1.next()) {
        int totalCount = rs.getInt("charge"); 
        int oprice=rs1.getInt("Oprice");
%>



 <div class="price__card">
          <div class="price__card__ribbon">BESTSELLER</div>
          <h5>PLATINUM PACKAGE</h5>
           <h2>Pickup & Drop</h2>
          <h6>Charges@</h6>
         <h3><sup>Rs</sup><del><%= oprice %></del>&nbsp;&nbsp;<sup>Rs</sup><span><%= totalCount %></span></h3>
        
          
                <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>   
          
          
          
          
                <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
    ResultSet rs = ps.executeQuery();
%>
          <div class="data">
          <table>
          <tr>
          <th>Services</th>
          <th>Charge</th>
          </tr>
                  
                   <%
        while (rs.next()) {
        %>
   <tr>
                       <td><%= rs.getString("services") %></td> 
                        <td><%= rs.getInt("rate") %></td>
        </tr>
        <%
        }
        %>
        
       </table>
          </div>
          
          <a href="Uservices2.jsp">  <button class="btn">Go Premium</button></a>
        </div>
          

       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>



<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->



              <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
 PreparedStatement ps = con.prepareStatement("SELECT charge FROM offer WHERE id = 3");
    ResultSet rs = ps.executeQuery();
    
     PreparedStatement ps1 = con.prepareStatement("SELECT Oprice FROM offer WHERE id = 3");
    ResultSet rs1 = ps1.executeQuery();

    if (rs.next()&& rs1.next()) {
        int totalCount = rs.getInt("charge"); 
        int oprice=rs1.getInt("Oprice");
%>  
     
     

  <div class="price__card">
            
            <h5>GOLD PACKAGE</h5>
           <h2>In Store Service</h2>
           <h6>Charges@</h6>
           <h3><sup>Rs</sup><del><%= oprice %></del>&nbsp;&nbsp;<sup>Rs</sup><span><%= totalCount %></span></h3>
         
   
          
              <%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>     
          
          
          
          
               <%

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
    ResultSet rs = ps.executeQuery();
%>

          
          <div class="data">
         <table>
          <tr>
           <th>Services</th>
          <th>Charge</th>
           </tr>
                  
                   <%
        while (rs.next()) {
        %>
  
        
        <tr>
                        <td><%= rs.getString("services") %></td> 
                        <td><%= rs.getInt("rate") %></td>
        </tr>
        <%
        }
        %>
        
       </table>
          </div>
          <a href="Uservices3.jsp">     <button class="btn">Go Standard</button></a>
        </div>
        
        
               <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
        
        
        
        
        
      </div>
    </section>
      
      
      
<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->
<!---------------------------------------------------------------------------------------------------------------->





<!--FEEDBACK-->







    <section class="contact" id="feedback">
      <div class="section__container contact__container">
        <div class="contact__content">
          <p class="section__subheader">CONTACT US</p>
          <h2 class="section__header">Imagine Your bike Feeling New Again</h2>
          <p class="section__description">
            Experience the magic of a rejuvenated ride as we pamper your bike
            with precision care, leaving it feeling as good as new.
          </p>

        </div>
      </div>
    </section>

    <section class="section__container testimonial__container" id="client">
      <p class="section__subheader">CLIENT TESTIMONIALS</p>
      <h2 class="section__header">100% Approved By Customers</h2>
      <div class="swiper">
        <div class="swiper-wrapper">
          <!-- Slides -->
          <div class="swiper-slide">
            <div class="testimonial__card">
   
       
                
              <img src="imags/img30.jpg" alt="testimonial" />
              
 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='5' ");
    ResultSet rs = ps.executeQuery();
%> 

<%
        while (rs.next()) {
        %>
  
 
                <p>
                <div class="feedback1">
                    <center>
                    <%= rs.getString("ufeedback") %>
                   
                    </center>
                </div>
                </p>
                <h4> <%= rs.getString("uname") %></h4><br>
                <h6> Our Srevices Recommend to Another user :- <%= rs.getString("usrecommend") %></h6>
            </div>
          </div>
<%
        }
        %>
        
       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>





          <div class="swiper-slide">
            <div class="testimonial__card">
              <img src="imags/img31.jpg" alt="testimonial" />
              
                           
 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='6' ");
    ResultSet rs = ps.executeQuery();
%> 

<%
        while (rs.next()) {
        %>
  

                <p>
                <div class="feedback1">
                    <center>
                    <%= rs.getString("ufeedback") %>
                    </center>
                </div>
                </p>
                <h4> <%= rs.getString("uname") %></h4><br>
                <h6> Our Srevices Recommend to Another user :- <%= rs.getString("usrecommend") %></h6>
            </div>
          </div>
<%
        }
        %>
        
       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

              
              
            






          <div class="swiper-slide">
            <div class="testimonial__card">
              <img src="imags/img33.jpg" alt="testimonial" />
                          
 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();
%> 

<%
        while (rs.next()) {
        %>
  

                <p>
                <div class="feedback1">
                    <center>
                    <%= rs.getString("ufeedback") %>
                    </center>
                </div>
                </p>
                <h4> <%= rs.getString("uname") %></h4><br>
                <h6> Our Srevices Recommend to Another user :- <%= rs.getString("usrecommend") %></h6>
            </div>
          </div>
<%
        }
        %>
        
       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

          <div class="swiper-slide">
            <div class="testimonial__card">
              <img src="imags/img31.jpg" alt="testimonial" />
              
                           
 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();
%> 

<%
        while (rs.next()) {
        %>
  

                <p>
                <div class="feedback1">
                    <center>
                    <%= rs.getString("ufeedback") %>
                    </center>
                </div>
                </p>
                <h4> <%= rs.getString("uname") %></h4><br>
                <h6> Our Srevices Recommend to Another user :- <%= rs.getString("usrecommend") %></h6>
            </div>
          </div>
<%
        }
        %>
        
       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

              
              
            
          <div class="swiper-slide">
            <div class="testimonial__card">
              <img src="imags/img31.jpg" alt="testimonial" />
              
                           
 <%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();
%> 

<%
        while (rs.next()) {
        %>
  

                <p>
                <div class="feedback1">
                    <center>
                    <%= rs.getString("ufeedback") %>
                    </center>
                </div>
                </p>
                <h4> <%= rs.getString("uname") %></h4><br>
                <h6> Our Srevices Recommend to Another user :- <%= rs.getString("usrecommend") %></h6>
            </div>
          </div>
<%
        }
        %>
        
       <%
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

              
              
            


        </div>
        <!-- If we need pagination -->
        <div class="swiper-pagination"></div>
      </div>
<form action="UVfeedback.jsp">
        <button class="btn">Read More</button>
        </form>
    </section>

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

    <script src="https://unpkg.com/scrollreveal"></script>
    <script src="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.js"></script>
    <script src="main.js">
        
          function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar.style.width === '250px') {
            sidebar.style.width = '0'; // Close sidebar
        } else {
            sidebar.style.width = '250px'; // Open sidebar
        }
    }

    // Function to close the sidebar
    function closeSidebar() {
        document.getElementById('sidebar').style.width = '0';
    }
    </script>
  </body>
</html>
