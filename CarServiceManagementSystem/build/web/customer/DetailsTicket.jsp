<%-- 
    Document   : DetailsTicket
    Created on : Feb 16, 2025, 9:19:59 AM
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

            h3 a {
                display: inline-block;
                text-decoration: none;
                color: white;
                font-weight: bold;
                padding: 6px 15px;
                border-radius: 5px;
                transition: 0.3s ease-in-out;
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.2);
            }

            h3 a:hover {
                background: rgba(30, 60, 114, 0.8);
                color: #ffcc00;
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
                padding: 12px !important;
                border: 1px solid #ddd !important;
                text-align: center !important;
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
        </style>
    </head>
    <body>


        <jsp:include page="customerDasboard.jsp" />

        <h1>Service Mechanic And Service</h1>
        <div class="back-btn-container">
            <h3><a href="${pageContext.request.contextPath}/ServiceCustomerServlet?cusID=${sessionScope.customerLogin.custID}">Back</a></h3>
        </div>
        <table >
            <thead>
                <tr>
                    <th>Service Ticket ID</th>
                    <th>Service ID</th>
                    <th>Mechanic ID</th>
                    <th>Hourly Rate</th>
                    <th>Comment</th>
                    <th>Rate</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${requestScope.serviceMechanicDetail}" var="c">
                    <tr>
                        <td>${c.serviceTicketID}</td>
                        <td>${c.serviceID}</td>
                        <td>${c.mechanicID}</td>
                        <td>${c.hours}</td>
                        <td>${c.comment}</td>    
                        <td>${c.rate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>



        <h1>Customer Information</h1>

        <table border="1px">

            <thead>
                <tr>
                    <th>Customer ID</th>
                    <th>Customer Name</th>
                    <th>Customer Phone</th>
                    <th>Sex</th>
                    <th>Customer Address </th>
                </tr>
            </thead>
            <tbody>

                <c:forEach items="${requestScope.customerDetail}" var="c">


                    <tr>
                        <td>${c.custID}</td>
                        <td>${c.custName}</td>
                        <td>${c.phone}</td>
                        <td>${c.sex}</td>
                        <td>${c.cusAddress}</td>
                    </tr>
                </c:forEach>
            </tbody>

        </table>



        <h1></h1>


        <h1>Car Information</h1>
        <table border="1px">

            <thead>
                <tr>
                    <th>Car ID</th>
                    <th>Serial Number</th>
                    <th>Model</th>
                    <th>Color</th>
                    <th>Year</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="cars" items="${requestScope.carDetail}">
                    <tr>
                        <td>${cars.carID}</td>
                        <td>${cars.serialNumber}</td>
                        <td>${cars.model}</td>
                        <td>${cars.colour}</td>
                        <td>${cars.year}</td>
                    </tr>
                </c:forEach>



            </tbody>

        </table>





    </body>
</html>
