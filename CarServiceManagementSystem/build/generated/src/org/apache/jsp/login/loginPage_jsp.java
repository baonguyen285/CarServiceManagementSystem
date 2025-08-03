package org.apache.jsp.login;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class loginPage_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>JSP Page</title>\n");
      out.write("        \n");
      out.write("        <style>\n");
      out.write("            * {\n");
      out.write("    margin: 0;\n");
      out.write("    padding: 0;\n");
      out.write("    box-sizing: border-box;\n");
      out.write("}\n");
      out.write("\n");
      out.write("body {\n");
      out.write("    font-family: Arial, sans-serif;\n");
      out.write("    background-color: #f4f4f9;\n");
      out.write("    min-height: 100vh;\n");
      out.write("    display: flex;\n");
      out.write("    justify-content: center;\n");
      out.write("    align-items: center;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Center container */\n");
      out.write("center {\n");
      out.write("    background-color: #fff;\n");
      out.write("    padding: 40px;\n");
      out.write("    border-radius: 10px;\n");
      out.write("    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("    width: 100%;\n");
      out.write("    max-width: 400px;\n");
      out.write("    margin: 20px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Headings */\n");
      out.write("h1 {\n");
      out.write("    font-size: 24px;\n");
      out.write("    color: #333;\n");
      out.write("    margin-bottom: 20px;\n");
      out.write("    text-align: center;\n");
      out.write("}\n");
      out.write("\n");
      out.write("h3, h4 {\n");
      out.write("    margin-top: 10px;\n");
      out.write("    text-align: center;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Form styling */\n");
      out.write("form {\n");
      out.write("    display: flex;\n");
      out.write("    flex-direction: column;\n");
      out.write("    gap: 15px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("input[type=\"text\"] {\n");
      out.write("    width: 100%;\n");
      out.write("    padding: 15px 10px;\n");
      out.write("    border: 1px solid #ddd;\n");
      out.write("    border-radius: 5px;\n");
      out.write("    font-size: 16px;\n");
      out.write("    outline: none;\n");
      out.write("    transition: border-color 0.3s ease;\n");
      out.write("    margin-top: -10px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("input[type=\"text\"]:focus {\n");
      out.write("    border-color: #007bff;\n");
      out.write("}\n");
      out.write("\n");
      out.write("input[type=\"submit\"] {\n");
      out.write("    padding: 10px;\n");
      out.write("      background: linear-gradient(135deg, #2C3E50, #4CA1AF);\n");
      out.write("    color: #fff;\n");
      out.write("    border: none;\n");
      out.write("    border-radius: 5px;\n");
      out.write("    font-size: 16px;\n");
      out.write("    cursor: pointer;\n");
      out.write("    transition: background-color 0.3s ease;\n");
      out.write("    margin-bottom: 20px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("input[type=\"submit\"]:hover {\n");
      out.write("    background-color: #0056b3;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Placeholder styling */\n");
      out.write("input::placeholder {\n");
      out.write("    color: #999;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Error messages */\n");
      out.write("h3[style=\"color: red\"], h4[style=\"color: red\"] {\n");
      out.write("    font-size: 14px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Spacing between forms */\n");
      out.write("form + h1 {\n");
      out.write("    margin-top: 30px;\n");
      out.write("}\n");
      out.write("\n");
      out.write("/* Responsive design */\n");
      out.write("@media (max-width: 480px) {\n");
      out.write("    center {\n");
      out.write("        padding: 20px;\n");
      out.write("        width: 90%;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    h1 {\n");
      out.write("        font-size: 20px;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    input[type=\"text\"], input[type=\"submit\"] {\n");
      out.write("        font-size: 14px;\n");
      out.write("    }\n");
      out.write("}\n");
      out.write("        </style>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("   <center>\n");
      out.write("\n");
      out.write("        <h1 >GARAGE</h1>\n");
      out.write("        <form action=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/loginCustomerServlet\" accept-charset=\"UTF-8\">\n");
      out.write("\n");
      out.write("           <input type=\"text\" name=\"name\" required=\"\" placeholder=\"Customer Name\"><br>\n");
      out.write("           <input type=\"text\" name=\"phone\"required=\"\" placeholder=\"Customer Phone\"><br>\n");
      out.write("            <input type=\"submit\" value=\"LOGIN\">  \n");
      out.write("\n");
      out.write("        </form>\n");
      out.write("        <h3 style=\"color: red\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${requestScope.CustomerErr}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</h3>\n");
      out.write("        <h4 style=\"color: red\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${param.customerTimeOut}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</h4> \n");
      out.write("        <hr><br>\n");
      out.write("        <h1>Login By Name</h1>\n");
      out.write("        <form action=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/LoginStaffServlet\">\n");
      out.write("            <p> <input type=\"text\" name=\"txtname\" placeholder=\"Mechanics Name or Sale Name\"> </p>\n");
      out.write("            <p><input type=\"submit\" value=\"Login\" ></p>\n");
      out.write("        </form>\n");
      out.write("        <h3 style=\"color: red\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${requestScope.StaffError}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</h3>\n");
      out.write("        <h4 style=\"color: red\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${param.timeOut}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</h4>\n");
      out.write("\n");
      out.write("    </center>\n");
      out.write("        \n");
      out.write("        \n");
      out.write("      \n");
      out.write("        \n");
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
