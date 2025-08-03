<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Service Ticket</title>
        <style>
            /* Form */
            form {
                background: white;
                padding: 20px;
                margin: 20px auto;
                border-radius: 8px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                width: 50%;
                text-align: left;
            }

            form h2 {
                text-align: center;
                color: #2C3E50;
            }

            form label {
                font-weight: bold;
                display: block;
                margin-top: 10px;
            }

            form input {
                width: calc(100% - 22px);
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

          
            /* Bọc nút submit để căn giữa */
            .submit-container {
                display: flex;
                justify-content: center;
                margin-top: 10px;
            }

            /* Nút submit */
            form input[type="submit"] {
              background:#4CA1AF;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
                padding: 10px;
                width: 20%;
                text-align: center;
            }

            /* Nút Back */
            .btn {
               background:#4CA1AF;
                color: white;
                padding: 10px 15px;
                border-radius: 5px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.3s;
            }

            .btn:hover {
                background: #4CA1AF;
            }

        </style>

    </head>
    <body>

        <c:if test="${empty sessionScope.saleLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:if>

        <jsp:include page="saleDashBoard.jsp"/>

        <h3><a href="${pageContext.request.contextPath}/ServiceTicketServlet" class="btn">Back</a></h3>

        <form action="${pageContext.request.contextPath}/CreateServiceTicketServelet" accept-charset="UTF-8">
            <h2>Create Service Ticket</h2>

            <label>Ticket ID:</label>
            <input type="number" name="serviceTicketID" required placeholder="Ticket ID">

            <label>Date Received:</label>
            <input type="date" name="dateReceived" required>

            <label>Date Returned:</label>
            <input type="date" name="dateReturned" required>

            <label>Customer ID:</label>
            <input type="number" name="custID" required placeholder="Customer ID">

            <label>Car ID:</label>
            <input type="number" name="carID" required placeholder="Car ID">

            <div class="submit-container">
                <input type="submit" value="Create">
            </div>

        </form>

    </body>
</html>
