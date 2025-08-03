<%-- 
    Document   : updateMechanicServiceTicket
    Created on : Mar 13, 2025, 8:59:31 PM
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
            /* Căn chỉnh body */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h1 {
                color: #2C3E50;
            }

            /* Bảng */
            table {
                width: 80%;
                margin: auto;
                background: white;
                border-collapse: collapse;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                border-radius: 10px;
                overflow: hidden;
            }

            /* Header của bảng */
            th {
               background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
                padding: 15px;
            }

            /* Dòng dữ liệu */
            td {
                padding: 10px;
                border-bottom: 1px solid #ddd;
            }

            /* Input */
            input[type="text"], input[name="ServiceTicketID"], input[name="ServiceID"], input[name="mechanicID"] {
                width: 90%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            /* Nút UPDATE */
            input[type="submit"] {
                background: #2C3E50;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 5px;
                font-size: 14px;
                cursor: pointer;
                transition: 0.3s;
            }

            input[type="submit"]:hover {
                background: #4CA1AF;
            }

        </style>
    </head>
    <body>


        <jsp:include page="mechanicDasboard.jsp"/>
        <h1>Update Mechanic Service</h1>

        <c:choose>


            <c:when test="${empty requestScope.listMechanicTicket}">
                <h3 style="color: red">No Data From Mechanic Service ID Found !!!</h3>
            </c:when>


            <c:otherwise>

                <h3> ${requestScope.error}</h3>
                <h3 style="color: red"> ${requestScope.message}</h3>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Service Ticket ID</th>
                            <th>Service ID</th>
                            <th>Mechanic ID</th>
                            <th>Hours</th>
                            <th>Comment</th>
                            <th>Rate</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${requestScope.listMechanicTicket}" var="c">
                        <form action="${pageContext.request.contextPath}/UpdateServiceTicketServlet" method="post" accept-charset="UTF-8">
                            <tr>

                                <td><input name="ServiceTicketID" value="${c.serviceTicketID}" readonly=""></td>
                                <td><input name="ServiceID" value="${c.serviceID}" readonly=""></td>
                                <td><input name="mechanicID"  value="${c.mechanicID}" readonly=""></td>
                                <td><input type="text" name="hours" value="${c.hours}"></td>
                                <td><input type="text" name="comment" value="${c.comment}"></td>
                                <td><input type="text" name="rate" value="${c.rate}"></td>


                                <td>
                                    <input type="submit" value="UPDATE">
                                </td>
                            </tr>
                        </form>
                    </c:forEach>
                </tbody>
            </table>

        </table>

    </c:otherwise>






</c:choose>


</body>
</html>
