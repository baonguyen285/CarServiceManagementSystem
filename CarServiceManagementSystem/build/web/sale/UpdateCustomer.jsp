<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Customer</title>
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

            form input, form select {
                width: calc(100% - 22px);
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            /* Nhóm radio button */
            .radio-group {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .radio-group label {
                font-weight: normal;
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

        <jsp:include page="saleDashBoard.jsp"/>
        <h3><a href="${pageContext.request.contextPath}/searchCustomerServlet">BACK</a></h3>

        <h3 style="color: red">${requestScope.updateFail}</h3>

        <c:set var="c" value="${requestScope.custUpdate}"/>

        <form action="${pageContext.request.contextPath}/UpdateCustomerServlet" accept-charset="UTF-8" method="post"> 
            <label>ID</label>
            <input type="text" name="custID" readonly value="${c.custID}">

            <label>Name</label>
            <input type="text" name="custName" value="${c.custName}" required>

            <label>Phone</label>
            <input type="text" name="custPhone" value="${c.phone}">

            <label>Sex</label>
            <div class="radio-group">
                <input type="radio" id="male" name="sex" value="M" ${c.sex.trim() eq 'M'?'checked':''}>
                <label for="male">Male</label>

                <input type="radio" id="female" name="sex" value="F" ${c.sex.trim() eq 'F' ?'checked':''}>
                <label for="female">Female</label>
            </div>

            <label>Address</label>
            <input type="text" name="custAddress" value="${c.cusAddress}">

            <input type="submit" value="UPDATE">
        </form>

    </body>
</html>
