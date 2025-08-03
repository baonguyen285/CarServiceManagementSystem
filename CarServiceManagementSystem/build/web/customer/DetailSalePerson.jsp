<%-- 
    Document   : DetailSalePerson
    Created on : Mar 12, 2025, 9:54:55 AM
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

            h3 a {
                text-decoration: none;
                color: #1e3c72;
                font-weight: bold;
                padding: 8px 12px;
                border-radius: 5px;
                transition: all 0.3s ease-in-out;
                display: inline-block;
            }

            h3 a:hover {
                background: rgba(30, 60, 114, 0.2);
                color: #ffcc00;
            }

            table {
                width: 60%;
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
        </style>
    </head>
    <body>


        <jsp:include page="customerDasboard.jsp"/>
        <br>

        <h3><a href="${pageContext.request.contextPath}/ShowInvoiceServlet?custID=${sessionScope.customerLogin.custID}">Back</a></h3>
        <table border="1px">

            <th>Sale ID</th>
            <th>Sale Name</th>
            <th>Birthday</th>
            <th>Sex</th>
            <th>Sale Address</th>

            <tbody>
                <c:forEach var="c" items="${requestScope.personDetail}">

                <td>${c.salesID}</td>
                <td>${c.salesName}</td>
                <td>${c.birthday}</td>
                <td>${c.sex}</td>
                <td>${c.salesAddress}</td>

            </c:forEach>


        </tbody>
    </table>
</body>
</html>
