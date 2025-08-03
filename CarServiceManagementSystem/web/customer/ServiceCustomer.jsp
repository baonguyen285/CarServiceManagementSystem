<%-- 
    Document   : ServiceCustomer
    Created on : Feb 15, 2025, 1:59:31 PM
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
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                text-align: center;
                margin: 0;
                padding: 0;
            }

            h1 {
                color: #2a5298;
                margin-top: 20px;
            }

            p {
                font-size: 18px;
                color: #d9534f;
            }

            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                border-radius: 8px;
                overflow: hidden;
            }

            th, td {
                padding: 12px;
                border: 1px solid #ddd;
                text-align: center;
            }

            th {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                color: white;
            }

            td {
                background: #fff;
            }

            tr:nth-child(even) {
                background: #f9f9f9;
            }

            tr:hover {
                background: rgba(42, 82, 152, 0.2);
                transition: 0.3s ease-in-out;
            }

            input[type="submit"] {
                background: #1e3c72;
                color: white;
                padding: 8px 12px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                transition: 0.3s ease-in-out;
            }

            input[type="submit"]:hover {
                background: #ffcc00;
                color: black;
            }
        </style>
    </head>
    <body>

        <%
            HttpSession session2 = request.getSession(false);
            if (session2 == null || session2.getAttribute("customerLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?customerTimeOut=You Must Login First !!!");
                return;
            }
        %>


        <jsp:include page="customerDasboard.jsp" />     
    <center>
        <h1>Service Customer</h1>
    </center>



    <c:choose>

        <c:when test="${empty requestScope.service}">

            <p>No service records found.</p>

        </c:when>

        <c:otherwise>


            <table border="1px">

                <thead>
                    <tr>
                        <th>Service Ticket ID</th>
                        <th>Date Received</th>
                        <th>Date Returned</th>
                        <th>Customer ID</th>
                        <th>Car ID</th>
                        <th>Details</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="c" items="${requestScope.service}"> 
                    <form action="${pageContext.request.contextPath}/ServiceDetaiCustomerServlet">
                        <tr>
                            <td>${c.serviceTicketID}</td>
                            <td>${c.dateReceived}</td>
                            <td>${c.dateReturned}</td>
                            <td>${c.custID}</td>
                            <td>${c.carID}</td>
                            <td> <input type="submit" value="Details"></td>
                        <input type="hidden" value="${c.serviceTicketID}" name="serviceTicketID"> 
                        <input type="hidden" value="${c.custID}" name="custID">
                        <input type="hidden" value="${c.carID}" name="carID">

                        </tr>
                    </form>
                </c:forEach>
                <input name="custID" value="${c.custID}" hidden="">
                </tbody>

            </table>


        </c:otherwise>

    </c:choose>





</body>
</html>
