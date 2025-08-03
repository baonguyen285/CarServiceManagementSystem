<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Part</title>
        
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
            form input[type="submit"] {
                background: #2C3E50;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
                padding: 10px;
                margin-top: 10px;
                width: 100%;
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

        <h3><a href="${pageContext.request.contextPath}/ShowListPartServlet">Back</a></h3>

        <form action="${pageContext.request.contextPath}/AddPartServlet" method="POST" accept-charset="UTF-8">
            <h2>Create Part</h2>

            <label>ID</label>
            <input type="number" name="partID" required>

            <label>Name</label>
            <input type="text" name="partName" required>

            <label>Purchase Price</label>
            <input type="number" step="0.01" min="0" name="purchasePrice" required>

            <label>Retail Price</label>
            <input type="number" step="0.01" min="0" name="retailPrice" required>

            <input type="submit" value="Create">
        </form>

    </body>
</html>
