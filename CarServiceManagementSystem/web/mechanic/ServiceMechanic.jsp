<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Service Mechanic</title>

        <style>
            /* Body Styling */
            body {
                margin: 0;
                padding: 20px;
                font-family: 'Arial', sans-serif;
                background: #F4F4F4;
                color: #333;
                text-align: center;
            }

            /* Header Styling */
            .Header {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 15px;
                text-align: center;
                border-radius: 10px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                margin-bottom: 20px;
            }

            /* Link Styling */
            a {
                text-decoration: none;
                font-size: 16px;
                font-weight: bold;
                padding: 8px 12px;
                border-radius: 5px;
                transition: all 0.3s ease-in-out;
            }

            a:hover {
                background: rgba(255, 255, 255, 0.2);
                color: #ffcc00;
                transform: scale(1.1);
            }

            /* Add New Button */
            .add-new {
                display: inline-block;
                background: #27ae60;
                color: white;
                padding: 10px 15px;
                border-radius: 5px;
                margin-bottom: 15px;
            }

            .add-new:hover {
                background: #219150;
            }

            /* Table Styling */
            table {
                width: 80%;
                margin: 0 auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                overflow: hidden;
            }

            th, td {
                padding: 12px;
                text-align: center;
                border-bottom: 1px solid #ddd;
            }

            th {
               background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            /* Delete & Update Buttons */
            .delete-btn {
                color: #ff4d4d;
                font-weight: bold;
            }

            .delete-btn:hover {
                background: rgba(255, 0, 0, 0.2);
            }

            .update-btn {
                color: #2C3E50;
                font-weight: bold;
            }

            .update-btn:hover {
                background: rgba(0, 0, 255, 0.2);
            }

            /* Message Styling */
            .message {
                color: red;
                font-weight: bold;
                margin-bottom: 15px;
            }

            .delete-btn {
                display: inline-block;
                background-color: #e74c3c !important; /* Màu đỏ */
                color: white !important;
                padding: 8px 12px;
                border-radius: 5px;
                font-weight: bold;
                text-decoration: none;
                transition: all 0.3s ease-in-out;
            }

            .delete-btn:hover {
                background-color: #c0392b !important; /* Màu đỏ đậm hơn */
                transform: scale(1.1);
            }

            /* Update Button */
            .update-btn {
                display: inline-block;
                background: #2980b9; /* Màu xanh */
                color: white;
                padding: 8px 12px;
                border-radius: 5px;
                font-weight: bold;
                text-decoration: none;
                transition: all 0.3s ease-in-out;
            }

            .update-btn:hover {
                background: #1c638d; /* Màu xanh đậm hơn */
                transform: scale(1.1);
            }
        </style>

        <script type="text/javascript">
            function doDelete(serviceID) {
                if (confirm("You really want to delete id: " + serviceID + " ?")) {
                    window.location.href = "${pageContext.request.contextPath}/DeleteServiceServlet?serviceID=" + serviceID;
                }
            }
        </script>

    </head>
    <body>

        <jsp:include page="mechanicDasboard.jsp"/>

        <h3><a class="add-new" href="mechanic/addService.jsp">Add New Service</a></h3>
        <h3 class="message">${requestScope.message}</h3>

        <table>
            <thead>
                <tr>
                    <th>Service ID</th>     
                    <th>Service Name</th>
                    <th>Hourly Rate</th>
                    <th>Delete</th>
                    <th>Update</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${requestScope.serviceList}" var="c">
                    <tr>
                        <td>${c.serviceID}</td>
                        <td>${c.serviceName}</td>
                        <td>${c.hourlyRate}</td>
                        <td><a class="delete-btn" href="#" onclick="doDelete('${c.serviceID}')">Delete</a></td>
                        <td><a class="update-btn" href="${pageContext.request.contextPath}/updateServiceServlet?serviceID=${c.serviceID}">Update</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

    </body>
</html>
