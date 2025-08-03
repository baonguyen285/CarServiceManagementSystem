<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Car</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">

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

            /* Nút submit */
            form input[type="submit"] {
                background: #2C3E50;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
                padding: 10px;
                margin-top: 10px;
            }

            form input[type="submit"]:hover {
                background: #4CA1AF;
            }

        </style>
    </head>
    <body>

        <c:if test="${empty sessionScope.saleLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:if>

        <jsp:include page="saleDashBoard.jsp" />

        <h3><a href="${pageContext.request.contextPath}/CarManageServlet">Back</a></h3>

        <form action="${pageContext.request.contextPath}/AddCarServlet" accept-charset="UTF-8" method="post">
            <label>Car ID</label>
            <input type="number" name="carID" required>

            <label>Serial Number</label>
            <input type="text" name="serialNumber" required>

            <label>Model</label>
            <input type="text" name="model" required>

            <label>Colour</label>
            <input type="text" name="colour" required>

            <label>Year</label>
            <input type="number" name="year" required>

            <label>Price</label>
            <input type="text" name="carPrice" required>

            <input type="submit" value="Add">
        </form>

        <h3 style="color: red">${requestScope.carContains}</h3>

    </body>
</html>
