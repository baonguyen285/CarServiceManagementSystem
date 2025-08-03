<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Part</title>
        <style>
            /* Container */
            .container {
               margin: 100px auto;
                width: 50%;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
                background: white;
                text-align: center; /* Căn giữa nội dung bên trong */
            }

            h2, h3 {
                text-align: center;
            }

            /* Form */
            form {
                display: flex;
                flex-direction: column;
                align-items: center;
                width: 100%;
            }

            .form-group {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 100%;
                max-width: 500px; /* Giới hạn độ rộng form */
                margin-bottom: 10px;
            }

            .form-group label {
                font-weight: bold;
                width:10%;
                text-align: right;
                padding-right: 10px;
            }

            .form-group input {
                width: 60%;
                padding: 10px;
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
                width: 20%;
                background-color: #4CAF50;
                transition: 0.3s;
            }

            input[type="submit"]:hover {
                background-color: #388E3C;
            }

            /* Buttons */
            .btn {
                display: inline-block;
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

            .btn-container {
                margin-top: 10px;
            }
        </style>
    </head>
    <body>

        <jsp:include page="saleDashBoard.jsp" />

        <div class="container">
            <h2>Update Part</h2>

            <div class="btn-container">
                <h3><a href="${pageContext.request.contextPath}/ShowListPartServlet" class="btn">Back</a></h3>
            </div>

            <h3 style="color: red;">${requestScope.updateFail}</h3>

            <c:set var="c" value="${requestScope.updatePart}" />

            <form action="${pageContext.request.contextPath}/UpdatePartServlet" method="POST" accept-charset="UTF-8">
                <div class="form-group">
                    <label>Part ID:</label>
                    <input type="number" name="partId" value="${c.getPartID()}" readonly>
                </div>

                <div class="form-group">
                    <label>Part Name:</label>
                    <input type="text" name="partName" value="${c.getPartName()}" required>
                </div>

                <div class="form-group">
                    <label>Purchase Price:</label>
                    <input type="number" step="0.01" name="purchasePrice" value="${c.getPurchasePrice()}" required>
                </div>

                <div class="form-group">
                    <label>Retail Price:</label>
                    <input type="number" step="0.01" name="retailPrice" value="${c.getRetailPrice()}" required>
                </div>

                <input type="submit" value="Update" class="btn btn-update">
            </form>
        </div>

    </body>
</html>
