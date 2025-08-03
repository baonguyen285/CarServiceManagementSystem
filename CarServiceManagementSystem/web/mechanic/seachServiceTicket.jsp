<%-- 
    Document   : seachServiceTicket
    Created on : Jan 21, 2025, 10:30:51 AM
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
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
                text-align: center;
            }

            h1, h2 {
                margin-bottom: 20px;
            }

            form {
                background: rgba(255, 255, 255, 0.1);
                padding: 10px 20px;
                border-radius: 10px;
                display: inline-block;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            form input {
                margin: 5px 0;
                padding: 5px;
                width: 500px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
            }

            form input[type="submit"] {
                background: #1c638d;
                color: white;
                font-weight: bold;
                cursor: pointer;
                transition: 0.3s;
                width: 40%;
            }

            form input[type="submit"]:hover {
                background: #e67e22;
                color: white;
            }

            table {
                margin: 20px auto;
                border-collapse: collapse;
                width: 80%;
                background: rgba(255, 255, 255, 0.1);
            }

            table, th, td {
                border: 1px solid white;
                padding: 10px;
                text-align: center;
            }

            th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            td {
                background: rgba(255, 255, 255, 0.2);
            }


        </style>
    </head>
    <body>


        <jsp:include page="mechanicDasboard.jsp" />


</center>

<h1>SERVICE TICKET</h1>
<form accept-charset="UTF-8" action="${pageContext.request.contextPath}/ServiceTicketMechanicServlet" method="post" >
    <input type="number" placeholder="Customer ID" name="custID" value="${param.custID}"><br>
    <input type="number" placeholder="Car ID" name="carID" value="${param.carID}"> <br>
    <input type="text" name="dateReceived" placeholder="dateReceived" value="${param.dateReceived}"><br> 
    <input type="submit" value="SEARCH">
</form>  


<c:choose>


    <c:when test="${empty requestScope.ticketMechanic}">
        <h3 style="color: red">No Data From Service Ticket ID Found !!!</h3>
    </c:when>

    <c:otherwise>


    </table>


    <table border="1px">
        <thead>
        <th>Service Ticket ID</th>
        <th>Date Received</th>
        <th>Date Returned</th>
        <th>Customer ID</th>
        <th>Car ID</th>
    </thead>

    <tbody>

        <c:forEach items="${requestScope.ticketMechanic}" var="c">
            <tr>
                <td>${c.serviceTicketID}</td>
                <td>${c.dateReceived}</td>
                <td>${c.dateReturned}</td>
                <td>${c.custID}</td>
                <td>${c.carID}</td>
            </tr>
        </c:forEach>

    </tbody>
</table>
</c:otherwise>

</c:choose>






</body>
</html>
