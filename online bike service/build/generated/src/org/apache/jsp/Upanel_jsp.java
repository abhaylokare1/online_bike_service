package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class Upanel_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("<!DOCTYPE html>\n");
      out.write("\n");
      out.write("<html lang=\"en\">\n");
      out.write("  <head>\n");
      out.write("    <meta charset=\"UTF-8\" />\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n");
      out.write("    <link\n");
      out.write("      href=\"https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css\"\n");
      out.write("      rel=\"stylesheet\"\n");
      out.write("    />\n");
      out.write("    <link\n");
      out.write("      rel=\"stylesheet\"\n");
      out.write("      href=\"https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.css\"\n");
      out.write("    />\n");
      out.write("      <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css\">\n");
      out.write("    <link rel=\"stylesheet\" href=\"Upanel.css\" />\n");
      out.write("    <title>OnlineBikeServing</title>\n");
      out.write("  </head>\n");
      out.write("  <body>\n");
      out.write("      ");
    
          String a = (String) session.getAttribute("txt0");
  if (a!= null) {
        session.setAttribute("txt0", a); 
        } else {
           response.sendRedirect("ulogincode.jsp");
        }
      
      out.write(" \n");
      out.write("\n");
      out.write("    \n");
      out.write("    <header class=\"header\">\n");
      out.write("      <nav class=\"navba-r\">\n");
      out.write("        <div class=\"nav_1_bar\">\n");
      out.write("         \n");
      out.write("          <div class=\"nav__menu__btn\" id=\"menu-btn\">\n");
      out.write("            <i class=\"ri-menu-3-line\"></i>\n");
      out.write("          </div>\n");
      out.write("        </div>\n");
      out.write("          \n");
      out.write("          \n");
      out.write("        <ul class=\"nav__links\" id=\"nav-links\">\n");
      out.write("            \n");
      out.write("         <ul class=\"nav-links\">\n");
      out.write("            <li><a href=\"#Home\">Home</a></li>\n");
      out.write("            <li><a href=\"#About\">About</a></li>\n");
      out.write("            <li><a href=\"#Services\">Services</a></li>\n");
      out.write("            <li><a href=\"#price\">Price</a></li>\n");
      out.write("        \n");
      out.write("          \n");
      out.write("           </ul>\n");
      out.write("\n");
      out.write("        </ul>\n");
      out.write("          <div class=\"toggle-btn\" onclick=\"toggleSidebar()\">\n");
      out.write("            <img src=\"imags/img41.jpg\" alt=\"Profile Image\">\n");
      out.write("        </div>\n");
      out.write("      </nav>\n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("    \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        <div id=\"sidebar\" class=\"sidebar\">\n");
      out.write("<!--        <a href=\"javascript:void(0)\" class=\"close-btn\" onclick=\"closeSidebar()\">×</a>-->\n");
      out.write("<strong style=\"color: white; font-size: 13px;\"><center>");
      out.print( a);
      out.write("</center><br><br>\n");
      out.write("         <a href=\"About.jsp\"><i class=\"fa fa-user\"></i>&nbsp&nbsp;About us</a>\n");
      out.write("         <a href=\"UStatus.jsp\"><i class=\"fa fa-clock-o\"></i>&nbsp&nbsp; Status</a>\n");
      out.write("        <a href=\"Ufeedbackcode1.jsp\"><i class=\"fa fa-edit\"></i>&nbsp&nbsp; Feedback</a>\n");
      out.write("        <a href=\"UOrderdetail.jsp\"><i class=\"fa fa-cart-arrow-down\"></i>&nbsp&nbsp; Order Details</a>\n");
      out.write("        <a href=\"UCanclebooking.jsp\"><i class=\"fa fa-times\"></i>&nbsp&nbsp;Cancel Booking</a>\n");
      out.write("        <a href=\"Ubill.jsp\"><i class=\"fa fa-file\"></i>&nbsp&nbsp;Receipt</a>\n");
      out.write("        <a href=\"logout.jsp\"><i class=\"fa fa-power-off\"></i>&nbsp&nbsp; Logout</a>\n");
      out.write("         \n");
      out.write("        </strong>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("          \n");
      out.write("      <div class=\"section__container header__container\" id=\"Home\">\n");
      out.write("        <div class=\"header__content\">\n");
      out.write("          <h1>We Are Qualified & Professional</h1>\n");
      out.write("          <div class=\"header__btn\">\n");
      out.write("            \n");
      out.write("          </div>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("    </header>\n");
      out.write("\n");
      out.write("    <section class=\"banner__container\">\n");
      out.write("      <div class=\"banner__card\">\n");
      out.write("        <h4>Satisfaction Guaranteed or Your Dent Back.</h4>\n");
      out.write("      </div>\n");
      out.write("      <div class=\"banner__card\">\n");
      out.write("        <h4>Caring For Your bike The Way You Would.</h4>\n");
      out.write("      </div>\n");
      out.write("      <div class=\"banner__image\">\n");
      out.write("        <img src=\"imags/img16.jpg\" alt=\"banner\" />\n");
      out.write("      </div>\n");
      out.write("    </section>\n");
      out.write("\n");
      out.write("    <section class=\"section__container experience__container\" id=\"About\">\n");
      out.write("      <div class=\"experience__image\">\n");
      out.write("        <img src=\"imags/img1vs7.jpg\" alt=\"experience\" />\n");
      out.write("      </div>\n");
      out.write("      <div class=\"experience__content\">\n");
      out.write("        <p class=\"section__subheader\">WHO WE ARE</p>\n");
      out.write("        <h2 class=\"section__header\">\n");
      out.write("          We Have 25 Years Of Experience In This Field\n");
      out.write("        </h2>\n");
      out.write("        <p class=\"section__description\">\n");
      out.write("          With a rich legacy spanning 25 years, our commitment to excellence in\n");
      out.write("          bike servicing is unwavering. Our seasoned team brings a wealth of\n");
      out.write("          experience to ensure your vehicle receives top-notch care. Trust in\n");
      out.write("          our expertise to keep your bike running smoothly and safely.\n");
      out.write("        </p>\n");
      out.write("        <form action=\"About.jsp\">\n");
      out.write("            <button class=\"btn\">Read More</button></form>\n");
      out.write("      </div>\n");
      out.write("    </section>\n");
      out.write("\n");
      out.write("    <section class=\"service\" id=\"service\">\n");
      out.write("      <div class=\"section__container service__container\">\n");
      out.write("        <p class=\"section__subheader\">WHY CHOOSE US</p>\n");
      out.write("        <h2 class=\"section__header\">Great bike Service</h2>\n");
      out.write("        <p class=\"section__description\">\n");
      out.write("          Trust us to keep your automobile running smoothly and reliably.\n");
      out.write("        </p>\n");
      out.write("        <div class=\"service__grid\">\n");
      out.write("          <div class=\"service__card\">\n");
      out.write("            <img src=\"imags/img18.jpg\" alt=\"service\" />\n");
      out.write("            <h4>Aligned Wheel</h4>\n");
      out.write("            <p>\n");
      out.write("              Experience smoother rides and extended tire life with our wheel\n");
      out.write("              alignment service.\n");
      out.write("            </p>\n");
      out.write("          </div>\n");
      out.write("          <div class=\"service__card\">\n");
      out.write("            <img src=\"imags/img19.jpg\" alt=\"service\" />\n");
      out.write("            <h4>Electrical system</h4>\n");
      out.write("            <p>\n");
      out.write("              Elevate bike's electrical system to peak performance with our\n");
      out.write("              specialized expertise.\n");
      out.write("            </p>\n");
      out.write("          </div>\n");
      out.write("          <div class=\"service__card\">\n");
      out.write("            <img src=\"imags/img20.jpg\" alt=\"service\" />\n");
      out.write("            <h4>System Service</h4>\n");
      out.write("            <p>\n");
      out.write("              We utilize cutting-edge diagnostics and techniques to ensure\n");
      out.write("              optimal condition.\n");
      out.write("            </p>\n");
      out.write("          </div>\n");
      out.write("          <div class=\"service__card\">\n");
      out.write("            <img src=\"imags/img22.jpg\" alt=\"service\" />\n");
      out.write("            <h4>Engine Diagnostics</h4>\n");
      out.write("            <p>\n");
      out.write("              Unlock the secrets of your bike's performance with state-of-the-art\n");
      out.write("              diagnostic services.\n");
      out.write("            </p>\n");
      out.write("          </div>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("        \n");
      out.write("         \n");
      out.write("    </section>\n");
      out.write("      \n");
      out.write("   \n");
      out.write("    <section class=\"customisation\" id=\"Services\">\n");
      out.write("      <div class=\"section__container customisation__container\">\n");
      out.write("        <p class=\"section__subheader\">OUR CUSTOMISATION</p>\n");
      out.write("        <h2 class=\"section__header\">\n");
      out.write("         Bike Serving Matched with Great Workmanship\n");
      out.write("        </h2>\n");
      out.write("        <p class=\"section__description\">\n");
      out.write("          Our dedicated team of skilled technicians and mechanics takes pride in\n");
      out.write("          delivering top-tier servicing for your beloved vehicle.\n");
      out.write("    </p>\n");
      out.write("\n");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("SELECT COUNT(vno) AS total_count FROM cbooking;");
    ResultSet rs = ps.executeQuery();
   if (rs.next()) {
        int totalCount = rs.getInt("total_count");

      out.write("\n");
      out.write("\n");
      out.write("        <div class=\"customisation__grid\">\n");
      out.write("                     <div class=\"customisation__card\">\n");
      out.write("<!--            <h4>0</h4>\n");
      out.write("            <p>Transparency</p>-->\n");
      out.write("          </div>\n");
      out.write("          <div class=\"customisation__card\">\n");
      out.write("              <!-- Display the count dynamically -->\n");
      out.write("              <h4>");
      out.print( totalCount );
      out.write("+</h4>\n");
      out.write("              <p>Done Projects</p>\n");
      out.write("                </div>\n");
      out.write("              \n");
      out.write("              ");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write(" \n");
      out.write("   \n");
      out.write("          \n");
      out.write("          ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT COUNT(vno) AS total_count FROM sbooking;");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        int totalCount = rs.getInt("total_count"); 

      out.write("\n");
      out.write("    \n");
      out.write("          \n");
      out.write("          <div class=\"customisation__card\">\n");
      out.write("            <h4>");
      out.print( totalCount );
      out.write("+</h4>\n");
      out.write("           <p>Total Projects</p>\n");
      out.write("          </div>\n");
      out.write("                        <div class=\"customisation__card\">\n");
      out.write("<!--            <h4>0</h4>-->\n");
      out.write("<!--            <p>Done Projects</p>-->\n");
      out.write("          </div>\n");
      out.write("\n");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("    </section>\n");
      out.write("          \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("        \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!--Cards-->\n");
      out.write("    <section class=\"section__container price__container\" id=\"price\">\n");
      out.write("      <p class=\"section__subheader\">BEST PACKAGES</p>\n");
      out.write("      <h2 class=\"section__header\">Our Pricing Plans</h2>\n");
      out.write("      \n");
      out.write("      \n");
      out.write("                 ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
     PreparedStatement ps = con.prepareStatement("SELECT offername ,discharge   FROM offer WHERE id = 1");
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        String offer =rs.getString("offername");
          int discount=rs.getInt("discharge");
        

      out.write("\n");
      out.write("      \n");
      out.write("       <div class=\"marqueetag\">\n");
      out.write("           <marquee>");
      out.print(offer);
      out.write(" Offer and get Flate ");
      out.print(discount);
      out.write("% Discount Please Note: Our payment method is currently OFFLINE Only</marquee>\n");
      out.write("   \n");
      out.write("</div>\n");
      out.write("\n");
      out.write("       ");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write(" \n");
      out.write("      <p class=\"section__description\">\n");
      out.write("         \n");
      out.write(" We offer a range of affordable and flexible pricing options.\n");
      out.write("      </p>\n");
      out.write("      \n");
      out.write("      \n");
      out.write("        \n");
      out.write("      \n");
      out.write("\n");
      out.write("           ");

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

      out.write("\n");
      out.write("\n");
      out.write("  \n");
      out.write("      \n");
      out.write("      \n");
      out.write(" <div class=\"price__grid\">\n");
      out.write("        <div class=\"price__card\">\n");
      out.write("            <h5>SILVER PACKAGE </h5>\n");
      out.write("          <h2>DoorStep Service</h2>\n");
      out.write("          <h6>charges @</h6>\n");
      out.write("          <h3><sup>Rs</sup><del>");
      out.print( oprice );
      out.write("</del>&nbsp;&nbsp;<sup>Rs</sup><span>");
      out.print( totalCount );
      out.write("</span></h3>\n");
      out.write("          \n");
      out.write("       ");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("   \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("              ");
    
                  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
   ResultSet rs = ps.executeQuery();

      out.write("\n");
      out.write("      \n");
      out.write("          <div class=\"data\">\n");
      out.write("         <table>\n");
      out.write("          <tr>\n");
      out.write("           <th>Services</th>\n");
      out.write("          <th>Charge</th>\n");
      out.write("           </tr>\n");
      out.write("                  \n");
      out.write("                   ");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("        \n");
      out.write("        <tr>\n");
      out.write("\n");
      out.write("            <td>");
      out.print( rs.getString("services") );
      out.write("</td> \n");
      out.write("                        <td>");
      out.print( rs.getInt("rate") );
      out.write("</td>\n");
      out.write("        </tr>\n");
      out.write("        ");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       </table>\n");
      out.write("          </div>\n");
      out.write("        <a href=\"Uservices1.jsp\"><button class=\"btn\">Go Basic</button> </a>\n");
      out.write("           \n");
      out.write("        </div>\n");
      out.write(" \n");
      out.write("        ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("           ");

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

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write(" <div class=\"price__card\">\n");
      out.write("          <div class=\"price__card__ribbon\">BESTSELLER</div>\n");
      out.write("          <h5>PLATINUM PACKAGE</h5>\n");
      out.write("           <h2>Pickup & Drop</h2>\n");
      out.write("          <h6>Charges@</h6>\n");
      out.write("         <h3><sup>Rs</sup><del>");
      out.print( oprice );
      out.write("</del>&nbsp;&nbsp;<sup>Rs</sup><span>");
      out.print( totalCount );
      out.write("</span></h3>\n");
      out.write("        \n");
      out.write("          \n");
      out.write("                ");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("   \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("                ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345");
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
    ResultSet rs = ps.executeQuery();

      out.write("\n");
      out.write("          <div class=\"data\">\n");
      out.write("          <table>\n");
      out.write("          <tr>\n");
      out.write("          <th>Services</th>\n");
      out.write("          <th>Charge</th>\n");
      out.write("          </tr>\n");
      out.write("                  \n");
      out.write("                   ");

        while (rs.next()) {
        
      out.write("\n");
      out.write("   <tr>\n");
      out.write("                       <td>");
      out.print( rs.getString("services") );
      out.write("</td> \n");
      out.write("                        <td>");
      out.print( rs.getInt("rate") );
      out.write("</td>\n");
      out.write("        </tr>\n");
      out.write("        ");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       </table>\n");
      out.write("          </div>\n");
      out.write("          \n");
      out.write("          <a href=\"Uservices2.jsp\">  <button class=\"btn\">Go Premium</button></a>\n");
      out.write("        </div>\n");
      out.write("          \n");
      out.write("\n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("              ");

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

      out.write("  \n");
      out.write("     \n");
      out.write("     \n");
      out.write("\n");
      out.write("  <div class=\"price__card\">\n");
      out.write("            \n");
      out.write("            <h5>GOLD PACKAGE</h5>\n");
      out.write("           <h2>In Store Service</h2>\n");
      out.write("           <h6>Charges@</h6>\n");
      out.write("           <h3><sup>Rs</sup><del>");
      out.print( oprice );
      out.write("</del>&nbsp;&nbsp;<sup>Rs</sup><span>");
      out.print( totalCount );
      out.write("</span></h3>\n");
      out.write("         \n");
      out.write("   \n");
      out.write("          \n");
      out.write("              ");

    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("     \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("               ");


try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ahdoorstep limit 10 ");
    ResultSet rs = ps.executeQuery();

      out.write("\n");
      out.write("\n");
      out.write("          \n");
      out.write("          <div class=\"data\">\n");
      out.write("         <table>\n");
      out.write("          <tr>\n");
      out.write("           <th>Services</th>\n");
      out.write("          <th>Charge</th>\n");
      out.write("           </tr>\n");
      out.write("                  \n");
      out.write("                   ");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("        \n");
      out.write("        <tr>\n");
      out.write("                        <td>");
      out.print( rs.getString("services") );
      out.write("</td> \n");
      out.write("                        <td>");
      out.print( rs.getInt("rate") );
      out.write("</td>\n");
      out.write("        </tr>\n");
      out.write("        ");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       </table>\n");
      out.write("          </div>\n");
      out.write("          <a href=\"Uservices3.jsp\">     <button class=\"btn\">Go Standard</button></a>\n");
      out.write("        </div>\n");
      out.write("        \n");
      out.write("        \n");
      out.write("               ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("      </div>\n");
      out.write("    </section>\n");
      out.write("      \n");
      out.write("      \n");
      out.write("      \n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("<!---------------------------------------------------------------------------------------------------------------->\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!--FEEDBACK-->\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("    <section class=\"contact\" id=\"feedback\">\n");
      out.write("      <div class=\"section__container contact__container\">\n");
      out.write("        <div class=\"contact__content\">\n");
      out.write("          <p class=\"section__subheader\">CONTACT US</p>\n");
      out.write("          <h2 class=\"section__header\">Imagine Your bike Feeling New Again</h2>\n");
      out.write("          <p class=\"section__description\">\n");
      out.write("            Experience the magic of a rejuvenated ride as we pamper your bike\n");
      out.write("            with precision care, leaving it feeling as good as new.\n");
      out.write("          </p>\n");
      out.write("\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("    </section>\n");
      out.write("\n");
      out.write("    <section class=\"section__container testimonial__container\" id=\"client\">\n");
      out.write("      <p class=\"section__subheader\">CLIENT TESTIMONIALS</p>\n");
      out.write("      <h2 class=\"section__header\">100% Approved By Customers</h2>\n");
      out.write("      <div class=\"swiper\">\n");
      out.write("        <div class=\"swiper-wrapper\">\n");
      out.write("          <!-- Slides -->\n");
      out.write("          <div class=\"swiper-slide\">\n");
      out.write("            <div class=\"testimonial__card\">\n");
      out.write("   \n");
      out.write("       \n");
      out.write("                \n");
      out.write("              <img src=\"imags/img30_1.jpg\" alt=\"testimonial\" />\n");
      out.write("              \n");
      out.write(" ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='5' ");
    ResultSet rs = ps.executeQuery();

      out.write(" \n");
      out.write("\n");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write(" \n");
      out.write("                <p>\n");
      out.write("                <div class=\"feedback1\">\n");
      out.write("                    <center>\n");
      out.write("                    ");
      out.print( rs.getString("ufeedback") );
      out.write("\n");
      out.write("                   \n");
      out.write("                    </center>\n");
      out.write("                </div>\n");
      out.write("                </p>\n");
      out.write("                <h4> ");
      out.print( rs.getString("uname") );
      out.write("</h4><br>\n");
      out.write("                <h6> Our Srevices Recommend to Another user :- ");
      out.print( rs.getString("usrecommend") );
      out.write("</h6>\n");
      out.write("            </div>\n");
      out.write("          </div>\n");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("          <div class=\"swiper-slide\">\n");
      out.write("            <div class=\"testimonial__card\">\n");
      out.write("              <img src=\"imags/img31.jpg\" alt=\"testimonial\" />\n");
      out.write("              \n");
      out.write("                           \n");
      out.write(" ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='6' ");
    ResultSet rs = ps.executeQuery();

      out.write(" \n");
      out.write("\n");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("\n");
      out.write("                <p>\n");
      out.write("                <div class=\"feedback1\">\n");
      out.write("                    <center>\n");
      out.write("                    ");
      out.print( rs.getString("ufeedback") );
      out.write("\n");
      out.write("                    </center>\n");
      out.write("                </div>\n");
      out.write("                </p>\n");
      out.write("                <h4> ");
      out.print( rs.getString("uname") );
      out.write("</h4><br>\n");
      out.write("                <h6> Our Srevices Recommend to Another user :- ");
      out.print( rs.getString("usrecommend") );
      out.write("</h6>\n");
      out.write("            </div>\n");
      out.write("          </div>\n");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("              \n");
      out.write("              \n");
      out.write("            \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("          <div class=\"swiper-slide\">\n");
      out.write("            <div class=\"testimonial__card\">\n");
      out.write("              <img src=\"imags/img33.jpg\" alt=\"testimonial\" />\n");
      out.write("                          \n");
      out.write(" ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();

      out.write(" \n");
      out.write("\n");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("\n");
      out.write("                <p>\n");
      out.write("                <div class=\"feedback1\">\n");
      out.write("                    <center>\n");
      out.write("                    ");
      out.print( rs.getString("ufeedback") );
      out.write("\n");
      out.write("                    </center>\n");
      out.write("                </div>\n");
      out.write("                </p>\n");
      out.write("                <h4> ");
      out.print( rs.getString("uname") );
      out.write("</h4><br>\n");
      out.write("                <h6> Our Srevices Recommend to Another user :- ");
      out.print( rs.getString("usrecommend") );
      out.write("</h6>\n");
      out.write("            </div>\n");
      out.write("          </div>\n");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("          <div class=\"swiper-slide\">\n");
      out.write("            <div class=\"testimonial__card\">\n");
      out.write("              <img src=\"imags/img31.jpg\" alt=\"testimonial\" />\n");
      out.write("              \n");
      out.write("                           \n");
      out.write(" ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();

      out.write(" \n");
      out.write("\n");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("\n");
      out.write("                <p>\n");
      out.write("                <div class=\"feedback1\">\n");
      out.write("                    <center>\n");
      out.write("                    ");
      out.print( rs.getString("ufeedback") );
      out.write("\n");
      out.write("                    </center>\n");
      out.write("                </div>\n");
      out.write("                </p>\n");
      out.write("                <h4> ");
      out.print( rs.getString("uname") );
      out.write("</h4><br>\n");
      out.write("                <h6> Our Srevices Recommend to Another user :- ");
      out.print( rs.getString("usrecommend") );
      out.write("</h6>\n");
      out.write("            </div>\n");
      out.write("          </div>\n");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("              \n");
      out.write("              \n");
      out.write("            \n");
      out.write("          <div class=\"swiper-slide\">\n");
      out.write("            <div class=\"testimonial__card\">\n");
      out.write("              <img src=\"imags/img31.jpg\" alt=\"testimonial\" />\n");
      out.write("              \n");
      out.write("                           \n");
      out.write(" ");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/obs?zeroDateTimeBehavior=convertToNull", "root", "12345"); 
    PreparedStatement ps = con.prepareStatement("select * from ufeedback Where fid='3' ");
    ResultSet rs = ps.executeQuery();

      out.write(" \n");
      out.write("\n");

        while (rs.next()) {
        
      out.write("\n");
      out.write("  \n");
      out.write("\n");
      out.write("                <p>\n");
      out.write("                <div class=\"feedback1\">\n");
      out.write("                    <center>\n");
      out.write("                    ");
      out.print( rs.getString("ufeedback") );
      out.write("\n");
      out.write("                    </center>\n");
      out.write("                </div>\n");
      out.write("                </p>\n");
      out.write("                <h4> ");
      out.print( rs.getString("uname") );
      out.write("</h4><br>\n");
      out.write("                <h6> Our Srevices Recommend to Another user :- ");
      out.print( rs.getString("usrecommend") );
      out.write("</h6>\n");
      out.write("            </div>\n");
      out.write("          </div>\n");

        }
        
      out.write("\n");
      out.write("        \n");
      out.write("       ");

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}

      out.write("\n");
      out.write("\n");
      out.write("              \n");
      out.write("              \n");
      out.write("            \n");
      out.write("\n");
      out.write("\n");
      out.write("        </div>\n");
      out.write("        <!-- If we need pagination -->\n");
      out.write("        <div class=\"swiper-pagination\"></div>\n");
      out.write("      </div>\n");
      out.write("<form action=\"UVfeedback.jsp\">\n");
      out.write("        <button class=\"btn\">Read More</button>\n");
      out.write("        </form>\n");
      out.write("    </section>\n");
      out.write("\n");
      out.write("    <footer class=\"footer\">\n");
      out.write("      <div class=\"section__container subscribe__container\">\n");
      out.write("        <div class=\"subscribe__content\">\n");
      out.write("          <p class=\"section__subheader\">OUR NEWSLETTER</p>\n");
      out.write("          <h2 class=\"section__header\">Subscribe To Our Newsletter</h2>\n");
      out.write("          <p class=\"section__description\">\n");
      out.write("            Subscribe to our newsletter and receive exclusive content, expert\n");
      out.write("            insights, and special offers delivered directly to your inbox.\n");
      out.write("          </p>\n");
      out.write("        </div>\n");
      out.write("       \n");
      out.write("      </div>\n");
      out.write("      <div class=\"section__container footer__container\">\n");
      out.write("        <div class=\"footer__col\">\n");
      out.write("          \n");
      out.write("          <p class=\"section__description\">\n");
      out.write("            With a rich legacy spanning 25 years, our commitment to excellence\n");
      out.write("            in bike servicing is unwavering.\n");
      out.write("          </p>\n");
      out.write("          <ul class=\"footer__socials\">\n");
      out.write("            <li>\n");
      out.write("              <a href=\"https://www.facebook.com\"><i class=\"ri-facebook-fill\"></i></a>\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("              <a href=\"https://www.apnamechanic.com/services/\"><i class=\"ri-google-fill\"></i></a>\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("              <a href=\"https://www.instagram.com/rx100.soham__96k?igsh=ajF0MXRqYzZweWNt\"><i class=\"ri-instagram-line\"></i></a>\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("              <a href=\"https://youtu.be/Dl5evmiQugY?si=G8j4KfG7PKZ6rE_y\"><i class=\"ri-youtube-line\"></i></a>\n");
      out.write("            </li>\n");
      out.write("          </ul>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"footer__col\">\n");
      out.write("          <h4>Our Services</h4>\n");
      out.write("          <ul class=\"footer__links\">\n");
      out.write("            <li><a href=\"#\">Skilled Mechanics</a></li>\n");
      out.write("            <li><a href=\"#\">Routine Maintenance</a></li>\n");
      out.write("            <li><a href=\"#\">Customized Solutions</a></li>\n");
      out.write("            <li><a href=\"#\">Competitive Pricing</a></li>\n");
      out.write("            <li><a href=\"#\">Satisfaction Guaranteed</a></li>\n");
      out.write("          </ul>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"footer__col\">\n");
      out.write("          <h4>Contact Info</h4>\n");
      out.write("          <ul class=\"footer__links\">\n");
      out.write("            <li>\n");
      out.write("              <p>\n");
      out.write("                Experience the magic of a rejuvenated ride as we pamper your bike\n");
      out.write("                with precision care\n");
      out.write("              </p>\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("              <p>Phone: <span>+91 9158485577</span></p>\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("              <p>Email: <span>abhaylokare123@gmail.com</span></p>\n");
      out.write("            </li>\n");
      out.write("          </ul>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("    </footer>\n");
      out.write("    <div class=\"footer__bar\">\n");
      out.write("     Thank you !!!\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <script src=\"https://unpkg.com/scrollreveal\"></script>\n");
      out.write("    <script src=\"https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.js\"></script>\n");
      out.write("    <script src=\"main.js\">\n");
      out.write("        \n");
      out.write("          function toggleSidebar() {\n");
      out.write("        const sidebar = document.getElementById('sidebar');\n");
      out.write("        if (sidebar.style.width === '250px') {\n");
      out.write("            sidebar.style.width = '0'; // Close sidebar\n");
      out.write("        } else {\n");
      out.write("            sidebar.style.width = '250px'; // Open sidebar\n");
      out.write("        }\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    // Function to close the sidebar\n");
      out.write("    function closeSidebar() {\n");
      out.write("        document.getElementById('sidebar').style.width = '0';\n");
      out.write("    }\n");
      out.write("    </script>\n");
      out.write("  </body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
