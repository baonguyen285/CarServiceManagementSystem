<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Car</title>
        <style>
            /* Container */
            .container {
                width: 50%;
                margin: auto;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
            }

            /* Form */
            form {
                display: flex;
                flex-direction: column;
            }

            label {
                font-weight: bold;
                margin-top: 10px;
            }

            input[type="text"], input[type="number"] {
                padding: 10px;
                margin: 5px 0;
                width: 100%;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            input[type="submit"] {
                margin-top: 15px;
                padding: 10px;
                border: none;
                cursor: pointer;
                color: white;
                border-radius: 5px;
            }

            .btn-update {
                background-color: #4CAF50;
            }

            .btn-update:hover {
                background-color: #388E3C;
            }

            /* Buttons */
            .btn {
                text-decoration: none;
                padding: 8px 12px;
                background-color: #3498db;
                color: white;
                border-radius: 5px;
                font-weight: bold;
                transition: 0.3s;
            }

            .btn:hover {
                background-color: #2980b9;
            }

        </style>
    </head>
    <body>

        <jsp:include page="saleDashBoard.jsp" />

        <div class="container">
            <h2>Update Car Information</h2>

            <h3><a href="${pageContext.request.contextPath}/CarManageServlet" class="btn">Back</a></h3>

            <c:set var="c" value="${requestScope.updateCar}" />

            <form action="${pageContext.request.contextPath}/UpdateCarsServlet" method="post" accept-charset="UTF-8">
                <label>Car ID:</label>
                <input type="number" name="carID" value="${c.carID}" readonly>

                <label>Serial Number:</label>
                <input type="text" name="serialNumber" value="${c.serialNumber}" required>

                <label>Model:</label>
                <input type="text" name="model" value="${c.model}" required>

                <label>Color:</label>
                <input type="text" name="colour" value="${c.colour}" required>

                <label>Year:</label>
                <input type="number" name="year" value="${c.year}" required>

                <label>Car Price:</label>
                <input type="number" step="0.01" name="carPrice" value="${c.carPrice}" required>

                <input type="submit" value="Update" class="btn btn-update">
            </form>
        </div>

    </body>
</html>
