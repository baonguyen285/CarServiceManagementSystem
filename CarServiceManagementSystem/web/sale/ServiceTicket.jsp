<%-- 
    Document   : ServiceTicket
    Created on : Mar 6, 2025, 7:59:16 PM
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
            /* Tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h3 {
                color: #2C3E50;
                margin-top: 20px;
            }

            /* Link "Create Service Ticket" */
            h3 a {
                text-decoration: none;
                color: #fff;
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 10px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            h3 a:hover {
                background: #ffcc00;
                color: #2C3E50;
            }

            /* Bảng danh sách service ticket */
            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            table, th, td {
                border: 1px solid #ddd;
                text-align: center;
                padding: 10px;
            }

            th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            /* Thông báo lỗi */
            h3[style="color: red"] {
                color: red;
                font-weight: bold;
            }

        </style>
    </head>
    <body>

        <c:if test="${empty sessionScope.saleLogin}">

            <c:redirect url="loginPage.jsp?errorMechanic=You Must Login First !!!"/>


        </c:if>
        <jsp:include page="saleDashBoard.jsp" />


        <h3><a href="sale/createServiceTicket.jsp">Create Service Ticket</a></h3>
        <table border="1px">
            <tr>
                <th>Service Ticket ID</th>
                <th>Date Received</th>
                <th>Date Return</th>
                <th>Customer ID</th>
                <th>Car ID</th>
            </tr>
            <c:forEach var="s" items="${requestScope.serviceTicket}">
                <tr>
                    <td>${s.serviceTicketID}</td>
                    <td>${s.dateReceived}</td>
                    <td>${s.dateReturned}</td>
                    <td>${s.custID}</td>
                    <td>${s.carID}</td> 

                </tr>

            </c:forEach>    
        </table>
        <h3 style="color: red">${requestScope.ticketExist}</h3>

        <h3 style="color: red">${requestScope.errorCreate}</h3>
        <h3 style="color: red"> ${requestScope.wrong}</h3>






    </body>
</html>
