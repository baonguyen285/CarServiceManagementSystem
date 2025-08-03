<%-- 
    Document   : AddCustomer
    Created on : Mar 6, 2025, 2:56:48 PM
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
            .back-btn {
                display: inline-block;
                background-color: #2C3E50;
                color: white;
                padding: 10px 15px;
                text-decoration: none;
                border-radius: 5px;
                font-weight: bold;
                position: absolute;
                top: 20px;
                left: 20px;
                transition: 0.3s;
            }

            .back-btn:hover {
                background-color: #4CA1AF;
            }
        </style>
    </head>
    <body>
        <c:if test="${empty sessionScope.saleLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:if>

        <jsp:include page="saleDashBoard.jsp"/>

        <H3><a href="${pageContext.request.contextPath}/searchCustomerServlet">BACK</a></H3>

        <h3 style="color: red">${requestScope.idexist}</h3>
        <h3 style="color: red">${requestScope.error}</h3>

        <form action="${pageContext.request.contextPath}/AddCustomerServlet" accept-charset="UTF-8">
            ID  <input type="text" name="custID" placeholder="custID" required=""> <br>
            Name  <input type="text" name="custName" placeholder="custName" required=""> <br>
            Phone  <input type="text" name="custPhone" placeholder="custPhone" required=""> <br>
            Male<input type="radio" name="custSex" value="M" required="">  
            Female <input type="radio" name="custSex" value="F"> <br>
            Address <input type="text" name="custAddress" placeholder="custAddress" required=""> <br>

            <input type="submit" value="ADD"> 
        </form>
        <h4 style="color: red">${requestScope.custExist}</h4>

    </body>


</html>
