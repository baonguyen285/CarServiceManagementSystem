<%-- 
    Document   : customerDasboard
    Created on : Feb 8, 2025, 9:07:32 AM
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

            .Header {
           background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 15px;
                text-align: center;
                border-radius: 10px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            .Header a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                font-weight: bold;
                margin: 0 12px;
                padding: 8px 12px;
                border-radius: 5px;
                transition: all 0.3s ease-in-out;
            }

            .Header a:hover {
                 background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: #ffcc00;
                transform: scale(1.1);
            }

            .Header a:last-child {
                color: #ff4d4d;
                font-weight: bold;
            }

        </style>
    </head>
    <body>



        <c:choose>

            <c:when test="${empty sessionScope.customerLogin}">
                <c:redirect url="../login/loginPage.jsp?customerTimeOut=You Must Login First !!!"/>
            </c:when>


            <c:otherwise>
            <center>


                <h1>Customer Page</h1>



                <div class="Header">
                    <center>
                        <a href="${pageContext.request.contextPath}/ServiceCustomerServlet?cusID=${sessionScope.customerLogin.custID}">Service Tickets And its Details </a> &nbsp; ||
                        <a href="${pageContext.request.contextPath}/ShowInvoiceServlet?custID=${sessionScope.customerLogin.custID}">Customer Invoice</a>||&nbsp;
                        <a href="${pageContext.request.contextPath}/ListCarsServlet">Show list Cars</a> &nbsp; ||
                        <a href="${pageContext.request.contextPath}/ShowWishlistServlet">Show your Wishlists</a> &nbsp; ||
                        <a href="${pageContext.request.contextPath}/ChangeProfileServlet?custID=${sessionScope.customerLogin.custID}">Change Profile</a> ||&nbsp;
                        <a href="${pageContext.request.contextPath}/logOutServlet">Logout</a>
                        <a style="color: #ffcc00">[${customerLogin.custName}]</a> 
                    </center>
                </div>

            </center>
        </c:otherwise>


    </c:choose>


</body>
</html>
