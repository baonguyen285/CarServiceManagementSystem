

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Invoice Page</title>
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

            a {
                text-decoration: none;
                color: #1e3c72;
                font-weight: bold;
                padding: 6px 10px;
                border-radius: 5px;
                transition: all 0.3s ease-in-out;
            }

            a:hover {
                background: rgba(30, 60, 114, 0.2);
                color: #ffcc00;
            }
        </style>
    </head>
    <body>
        <jsp:include page="customerDasboard.jsp"/>


        <br>

        <table border="1">
            <tr>
                <th>Invoice ID</th>
                <th>Invoice Date</th>
                <th>Sale ID</th>
                <th>Car ID</th>
                <th>Customer ID</th>
                <th>invoice Process</th>
                <th>Details</th>

            </tr>
            <c:forEach var="c" items="${requestScope.invoiceList}">
                <tr>
                    <td>${c.invoiceID}</td>
                    <td>${c.invoiceDate}</td>
                    <td>${c.salesID}</td>
                    <td>${c.carID}</td>
                    <td>${c.custID}</td>
                    <td>${c.invoiceProcess}</td>
                    <td><a href="${pageContext.request.contextPath}/InvoiceDetailServlet?saleID=${c.salesID}">Detail</a></td>

                </tr>
            </c:forEach>
        </table>





    </body>
</html>
