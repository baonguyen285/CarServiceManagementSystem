
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>

        <style>
            /* Căn chỉnh body */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
            }

            /* Căn trái nút Back */
            .back-btn {
                display: inline-block;
                background: #2C3E50;
                color: white;
                padding: 8px 12px;
                text-decoration: none;
                border-radius: 5px;
                font-weight: bold;
                margin: 15px;
            }

            .back-btn:hover {
                background: #4CA1AF;
            }

            /* Căn giữa form */
            form {
                width: 40%;
                margin: auto;
                background: white;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                text-align: left;
            }

            /* Style input */
            input[type="number"], input[type="text"] {
                width: 100%;
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            /* Nút UPDATE */
            input[type="submit"] {
                width: 100%;
                background: #2C3E50;
                color: white;
                padding: 12px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
            }

            input[type="submit"]:hover {
                background: #4CA1AF;
            }
        </style>
    </head>
    <body>
        <jsp:include page="mechanicDasboard.jsp" />


    <center>
        <h1>UPDATE SERVICE</h1>  
    </center>

    <h3><a href="ServiceServlet">Back</a></h3>


    <c:set value="${requestScope.serviceById}" var="c"/>
    <form action="updateServiceServlet" method="post" accept-charset="UTF-8">

        Service ID   <input type="number" name="serviceID" value="${c.serviceID}" readonly=""><br>
        Service Name  <input type="text" name="serviceName" value="${c.serviceName}"><br>
        Hourly Rate  <input type="number" name="hourlyRate" value="${c.hourlyRate}"><br>
        <input type="submit" value="UPDATE"> 
    </form>

</body>
</html>
