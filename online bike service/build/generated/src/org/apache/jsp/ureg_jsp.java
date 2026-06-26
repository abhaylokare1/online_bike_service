package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class ureg_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Registration Page</title>\n");
      out.write("    <style>\n");
      out.write("        /* General page styles */\n");
      out.write("        body {\n");
      out.write("            font-family: Franklin Gothic Medium, Arial Narrow;\n");
      out.write("            margin: 0;\n");
      out.write("            height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("            background: url('imags/img11.jpg') no-repeat center center fixed;\n");
      out.write("            background-size: cover; /* Background image will cover the entire viewport */\n");
      out.write("            background-attachment: fixed;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* Apply blur effect to the background */\n");
      out.write("        .background-blur {\n");
      out.write("            position: absolute;\n");
      out.write("            top: 0;\n");
      out.write("            left: 0;\n");
      out.write("            right: 0;\n");
      out.write("            bottom: 0;\n");
      out.write("            background: url('imags/img11.jpg') no-repeat center center fixed;\n");
      out.write("            background-size: cover;\n");
      out.write("            filter: blur(8px); /* Add the blur effect */\n");
      out.write("            z-index: -1; /* Ensure it's behind the registration form */\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* Container for the registration form */\n");
      out.write("        .container {\n");
      out.write("           \n");
      out.write("         background: rgba(255, 255, 255, 0.7); /*   Semi-transparent white background */\n");
      out.write("\n");
      out.write("            padding: 40px;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("            width: 100%;\n");
      out.write("            max-width: 400px;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("            z-index: 1; /* Ensure it stays in front of the blurred background */\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #333;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        label {\n");
      out.write("            font-size: 14px;\n");
      out.write("            color: #333;\n");
      out.write("            display: block;\n");
      out.write("            margin-bottom: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"text\"],\n");
      out.write("        input[type=\"email\"],\n");
      out.write("        input[type=\"password\"],\n");
      out.write("        input[type=\"submit\"] {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin: 10px 0;\n");
      out.write("            border: 1px solid #ccc;\n");
      out.write("            border-radius: 4px;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"submit\"] {\n");
      out.write("            background-color: #007BFF;\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"submit\"]:hover {\n");
      out.write("            background-color: #0056b3;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .error {\n");
      out.write("            color: red;\n");
      out.write("            font-size: 12px;\n");
      out.write("            margin-top: -10px;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .form-toggle {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 15px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .form-toggle a {\n");
      out.write("            color: #007BFF;\n");
      out.write("            text-decoration: none;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .form-toggle a:hover {\n");
      out.write("            text-decoration: underline;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("    <div class=\"background-blur\"></div> <!-- Background with blur -->\n");
      out.write("\n");
      out.write("    <!-- Registration Form -->\n");
      out.write("    <div class=\"container\">\n");
      out.write("        <h2>Register</h2>\n");
      out.write("        <form method=\"post\" action=\"uregcode.jsp\">\n");
      out.write("            <label for=\"txt1\">Username:</label>\n");
      out.write("            <input type=\"text\" id=\"txt1\" name=\"txt1\" required>\n");
      out.write("\n");
      out.write("            <label for=\"txt2\">Email:</label>\n");
      out.write("            <input type=\"email\" id=\"txt2\" name=\"txt2\" required>\n");
      out.write("\n");
      out.write("            <label for=\"txt3\">Phone Number:</label>\n");
      out.write("            <input type=\"text\" id=\"txt3\" name=\"txt3\" required maxlength=\"10\" minlength=\"10\">\n");
      out.write("\n");
      out.write("            <label for=\"txt4\">Password:</label>\n");
      out.write("            <input type=\"password\" id=\"txt4\" name=\"txt4\" required maxlength=\"6\" minlength=\"6\">\n");
      out.write("\n");
      out.write("            <input type=\"submit\" value=\"Register\">\n");
      out.write("        </form>\n");
      out.write("\n");
      out.write("        <div class=\"form-toggle\">\n");
      out.write("            <p>Already have an account? <a href=\"ulogincode.jsp\">Login here</a></p>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("</body>\n");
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
