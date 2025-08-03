<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Cars</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">

        <script type="text/javascript">
            var contextPath = "${pageContext.request.contextPath}";
            function doDelete(carID) {
                if (carID && confirm("Bạn có chắc chắn muốn xóa xe với ID: " + carID + " không?")) {
                    window.location.href = contextPath + "/DeleteCarServlet?carID=" + carID;
                }
            }
        </script>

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

            /* Nút submit */
            .submit-container {
                display: flex;
                justify-content: center;
                margin-top: 10px;
            }

            form input[type="submit"] {
                background:#4CA1AF;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
                padding: 10px;
                width: 15%;
                display: flex;

            }

            form input[type="submit"]:hover {
                background: #4CA1AF;
            }

            /* Bảng */
            table {
                width: 80%;
                margin: auto;
                border-collapse: collapse;
                background: white;
                border-radius: 8px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                text-align: center;
            }

            th, td {
                padding: 10px;
                border-bottom: 1px solid #ddd;
            }

            th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            /* Nút */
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

            /* Nút Update */
            .btn-update {
                background: #3498db;
                color: white;
                padding: 5px 10px;
                border-radius: 5px;
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-update:hover {
                background: #2980b9;
            }

            /* Nút Delete */
            .btn-delete {
                background: #e74c3c;
                color: white;
                padding: 5px 10px;
                border-radius: 5px;
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-delete:hover {
                background: #c0392b;
            }

            /* Lỗi */
            .error {
                color: red;
                text-align: center;
            }

        </style>
    </head>
    <body>

        <c:if test="${empty sessionScope.saleLogin}">
            <c:redirect url="loginPage.jsp?errorMechanic=You Must Login First !!!"/>
        </c:if>

        <jsp:include page="saleDashBoard.jsp" />

        <h3><a href="sale/addCar.jsp" class="btn">Add Car</a></h3>

        <form action="${pageContext.request.contextPath}/CarManageServlet" accept-charset="UTF-8">
            <h2>Search Car</h2>

            <label>Serial Number</label>
            <input type="text" name="serialNumber" value="${param.serialNumber}">

            <label>Model</label>
            <input type="text" name="model" value="${param.model}">

            <label>Year</label>
            <input type="number" name="year" value="${param.year}">

            <div class="submit-container">
                <input type="submit" value="SEARCH">
            </div>
        </form>

        <h3 class="error">${requestScope.errorDelete}</h3>
        <h3 class="error">${requestScope.refuseDelete}</h3>

        <table>
            <tr>
                <th>Car ID</th> 
                <th>Serial Number</th>
                <th>Model</th>
                <th>Color</th>
                <th>Year</th>
                <th>Price</th>
                <th>Update</th>
                <th>Delete</th>
            </tr>
            <c:forEach var="c" items="${requestScope.carList}">
                <tr>
                    <td>${c.carID}</td>
                    <td>${c.serialNumber}</td>
                    <td>${c.model}</td>
                    <td>${c.colour}</td>
                    <td>${c.year}</td>
                    <td>${c.carPrice}</td>
                    <td><a href="${pageContext.request.contextPath}/UpdateCarsServlet?carId=${c.carID}" class="btn-update">Update</a></td>
                    <td><a href="#" onclick="doDelete('${c.carID}')" class="btn-delete">Delete</a></td>
                </tr>
            </c:forEach>
        </table>

    </body>
</html>
