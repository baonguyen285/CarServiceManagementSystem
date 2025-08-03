<%-- 
    Document   : CustomerInvoice
    Created on : Mar 4, 2025, 12:06:18 PM
    Author     : tdinh
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Wishlist</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                text-align: center;
                margin: 0;
                padding: 0;
            }

            h2 {
                color: #2a5298;
                margin-top: 20px;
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

            td[colspan="9"] {
                font-size: 18px;
                font-weight: bold;
                color: #ff4d4d;
                padding: 20px;
            }
        </style>
    </head>
    <body>

        <jsp:include page="customerDasboard.jsp"/> <br>
    <center>


        <table border="1">
            <tr>
                <th>Car ID</th>
                <th>Car Serial Number</th>
                <th>Car Model</th>
                <th>Car Color</th>
                <th>Car Year</th>
                <th>Car Price</th>


            </tr>
            <c:choose>
                <c:when test="${not empty wishlist}">
                    <c:forEach var="car" items="${wishlist}">
                        <tr>
                            <td>${car.carID}</td>
                            <td>${car.serialNumber}</td>
                            <td>${car.model}</td>
                            <td>${car.colour}</td>
                            <td>${car.year}</td>
                            <td>${car.carPrice}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="9">Your wishlist is empty.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </table>


    </center>
</body>
</html>
