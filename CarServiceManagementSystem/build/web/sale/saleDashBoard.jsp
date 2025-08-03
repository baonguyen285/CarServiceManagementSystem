<%-- 
    Document   : saleDashBoard
    Created on : Mar 11, 2025, 7:58:59 AM
    Author     : tdinh
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>

        <style>
            /* Căn chỉnh tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h2 {
                color: #2C3E50;
            }

            /* Thanh điều hướng */
            .navbar {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 15px;
                border-radius: 8px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                display: flex;
                justify-content: center;
                gap: 20px;
            }

            /* Link trong thanh điều hướng */
            .navbar a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                font-weight: bold;
                padding: 10px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            /* Hiệu ứng hover */
            .navbar a:hover {
                background: rgba(255, 255, 255, 0.2);
                color: #ffcc00;
            }

        </style>
    </head>
    <body>


        <c:if test="${empty sessionScope.saleLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:if>






        <h3>Sales Dashboard</h3>
        <div class="navbar">
            <a href="${pageContext.request.contextPath}/searchCustomerServlet">Search Customers</a>
            <a href="${pageContext.request.contextPath}/CarManageServlet">Search Cars</a>
            <a href="${pageContext.request.contextPath}/ServiceTicketServlet">Service Ticket</a>
            <a href="${pageContext.request.contextPath}/ShowListPartServlet">Show List Parts</a>
            <a href="${pageContext.request.contextPath}/InvoiceListServlet">Sales Invoice</a>
            <a href="${pageContext.request.contextPath}/StatisticsServlet">Statistics</a>
            <a href="${pageContext.request.contextPath}/logOutServlet">Logout</a>
            <a style="color: #ffcc00">[${saleLogin.salesName}]</a> 
        </div>








    </body>
</html>
