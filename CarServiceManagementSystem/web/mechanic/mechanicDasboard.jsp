<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Mechanic Dashboard</title>
        <style>
            /* Body Styling */
            body {
                margin: 0;
                padding: 0;
                font-family: 'Arial', sans-serif;
                background: #F4F4F4;
                color: #333;
            }

            /* Header Styling */
            .Header {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 15px;
                text-align: center;
                border-radius: 10px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            /* Navigation Links */
            .Header a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                font-weight: bold;
                margin: 0 12px;
                padding: 8px 12px;
                border-radius: 5px;
                transition: all 0.3s ease-in-out;
            }

            /* Hover effect */
            .Header a:hover {
                background: rgba(255, 255, 255, 0.2);
                color: #ffcc00;
                transform: scale(1.1);
            }

            /* Mechanic Name (Last Link) */
            .Header a:last-child {
                color: #ff4d4d;
                font-weight: bold;
                background: rgba(255, 255, 255, 0.2);
                padding: 8px 12px;
                border-radius: 5px;
            }

            /* Title Styling */
            .Header h1 {
                color: white;
                font-size: 24px;
                margin-bottom: 10px;
            }
        </style>
    </head>
    <body>
    <center><h1>Mechanics Page</h1></center>
    <div class="Header">

        <a href="${pageContext.request.contextPath}/ServiceTicketMechanicServlet">View Service Ticket</a> ||
        <a href="${pageContext.request.contextPath}/UpdateServiceTicketServlet?mechanicId=${sessionScope.mechanicLogin.id}">Update Service Ticket</a> ||
        <a href="${pageContext.request.contextPath}/ServiceServlet">SERVICE</a> ||
        <a href="${pageContext.request.contextPath}/logOutServlet">Logout</a>
        <a>[${mechanicLogin.name}]</a>
    </div>

</body>
</html>
