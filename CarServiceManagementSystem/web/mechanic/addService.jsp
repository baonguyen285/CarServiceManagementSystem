<%-- 
    Document   : addService
    Created on : Jan 21, 2025, 7:21:09 PM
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
                background: linear-gradient(135deg, #34495e, #2c3e50);
                color: white;
                text-align: center;
                padding: 20px;
            }

            h1, h3 {
                color: #2980b9;
            }

            form {
                background: rgba(255, 255, 255, 0.1);
                padding: 20px;
                border-radius: 10px;
                display: inline-block;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.3);
                text-align: left;
            }

            form input {
                width: 100%;
                padding: 8px;
                margin: 10px 0;
                border-radius: 5px;
                border: none;
            }

            form input[type="submit"] {
                background: #1c638d;
                color: white;
                font-weight: bold;
                cursor: pointer;
                transition: 0.3s;
            }

            form input[type="submit"]:hover {
                background: #e67e22;
            }

            a {
                color: #ffcc00;
                text-decoration: none;
                font-weight: bold;
            }

            a:hover {
                color: #e67e22;
            }


            .back-btn {
                display: inline-block;
                background: #0056b3;
                color: white;
                padding: 10px 15px;
                font-size: 16px;
                font-weight: bold;
                border-radius: 5px;
                text-decoration: none;
                transition: 0.3s;
                position: absolute;
                left: 30px; /* Căn lề trái */
                top: 150px; /* Điều chỉnh khoảng cách trên nếu cần */
            }

            .back-btn:hover {
                background: #2980b9;
                color: white;
            }
        </style>
    </head>
    <body>

        <c:choose>

            <c:when test="${empty sessionScope.mechanicLogin}">
                <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>

            </c:when>

            <c:otherwise>
                <jsp:include page="mechanicDasboard.jsp"/>


                <h3><a href="${pageContext.request.contextPath}/ServiceServlet" class="back-btn">Back</a></h3>
                <h1>Add Service</h1>
                <h3 style="color: red">${requestScope.error}</h3>
                <form action= "${pageContext.request.contextPath}/addServiceServlet" method="post" accept-charset="UTF-8">
                    Service ID <input type="number" name="serviceID" required=""> <br>
                    service Name <input type="text" name="serviceName" required=""> <br>
                    Hourly Rate <input type="number" name="hourlyRate" required=""> <br>
                    <input type="SUBMIT" value="Add">


                </form>
            </c:otherwise>

        </c:choose>

    </body>
</html>
