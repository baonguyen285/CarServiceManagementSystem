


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
                margin: 0;
                padding: 0;
                background-color: #f4f4f4;
                text-align: center;
            }

            h1, h2, h3 {
                color: #333;
            }

            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            }

            table, th, td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: center;
            }

            th {
                background-color: #007bff;
                color: white;
            }

            td a {
                text-decoration: none;
                color: #007bff;
                font-weight: bold;
            }

            td a:hover {
                text-decoration: underline;
            }

            input[type="submit"] {
                background-color: #28a745;
                color: white;
                border: none;
                padding: 10px 20px;
                cursor: pointer;
                border-radius: 5px;
            }

            input[type="submit"]:hover {
                background-color: #218838;
            }

            form {
                background: white;
                padding: 20px;
                margin: 20px auto;
                width: 50%;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            }

            input[type="text"], input[type="number"] {
                width: calc(100% - 22px);
                padding: 10px;
                margin: 10px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            input[type="radio"] {
                margin: 0 10px;
            }

            form {
                text-align: left;
            }

            form input, form label {
                display: block;
                margin-bottom: 10px;
            }

            .radio-group {
                display: flex;
                justify-content: center;
                gap: 10px;
                align-items: center;
                margin-top:  -15px;
                border: 10px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="customerDasboard.jsp" />


        <c:set value="${requestScope.customer}" var="c"/>
        <form action="${pageContext.request.contextPath}/ChangeProfileServlet" method="post" accept-charset="UTF-8">

            ID: <input type="number" name="custID" readonly value="${c.custID}"><br>
            Name: <input type="text" name="custName" value="${c.custName}"><br>
            Phone: <input type="number" name="phone" value="${c.phone}"><br>
            Sex:
            <div class="radio-group">
                <input type="radio" name="sex" value="M" ${c.sex.trim() eq 'M' ? 'checked' : ''}> Male
                <input type="radio" name="sex" value="F" ${c.sex.trim() eq 'F' ? 'checked' : ''}> Female
            </div><br>
            Address <input type="text" name="custAddress" value="${c.cusAddress}"><br>
            <input type="submit" value="Update">
        </form>



    </body>
</html>
