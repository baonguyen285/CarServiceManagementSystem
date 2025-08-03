<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Management</title>

        <script type="text/javascript">
            var contextPath = "${pageContext.request.contextPath}";
            function doDelete(custID) {
                if (custID && confirm("Delete Id: " + custID + "  ?")) {
                    window.location.href = contextPath + "/DeleteCustomerServlet?custID=" + custID;
                }
            }

        </script>

        <style>
            /* Tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 20px;
                text-align: center;
            }

            /* Tiêu đề */
            h3 {
                color: #2C3E50;
                margin-top: 15px;
            }

            /* Link "Add Customer" */
            h3 a {
                text-decoration: none;
                color: #fff;
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 10px 20px;
                border-radius: 5px;
                transition: 0.3s;
                display: inline-block;
            }

            h3 a:hover {
                background: #ffcc00;
                color: #2C3E50;
            }

            /* Form tìm kiếm */
            form {
                width: 40%;
                margin: 15px auto;
                padding: 15px;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                border-radius: 8px;
                display: flex;
                gap: 10px;
                align-items: center;
            }

            input[type="text"] {
                flex: 1;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
            }

            input[type="submit"] {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
                border: none;
                cursor: pointer;
                font-weight: bold;
                padding: 8px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            input[type="submit"]:hover {
                background: #ffcc00;
                color: #2C3E50;
            }

            /* Bảng */
            table {
                width: 90%;
                margin: 20px auto;
                border-collapse: collapse;
                font-size: 16px;
                background: #fff;
                border-radius: 8px;
                overflow: hidden;
                box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            }

            /* Header */
            thead {
                 background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            th, td {
                padding: 12px;
                border-bottom: 1px solid #ddd;
                text-align: center;
            }

            /* Dòng chẵn màu khác */
            tbody tr:nth-child(even) {
                background: #f2f2f2;
            }

            /* Nút Delete */
            .delete-btn {
                background: #dc3545;
                color: white;
                padding: 8px 12px;
                border-radius: 5px;
                text-decoration: none;
                transition: 0.3s;
            }

            .delete-btn:hover {
                background: #c82333;
            }

            /* Nút Update */
            .update-btn {
                background: #28a745;
                color: white;
                padding: 8px 12px;
                border-radius: 5px;
                text-decoration: none;
                transition: 0.3s;
            }

            .update-btn:hover {
                background: #218838;
            }


        </style>
    </head>
    <body>

        <jsp:include page="saleDashBoard.jsp" />

        <h3><a href="${pageContext.request.contextPath}/sale/AddCustomer.jsp">Add Customer</a></h3>
        <h3 style="color:red">${requestScope.dFail}</h3>
        <h3 style="color:red">${requestScope.idexist}</h3>

        <form action="${pageContext.request.contextPath}/searchCustomerServlet" method="GET" accept-charset="UTF-8">
            <input type="text" name="custName" placeholder="Tên khách hàng" value="${param.custName}">
            <input type="submit" value="Tìm kiếm">
        </form>
        <table border="1px">
            <thead>
                <tr>
                    <th>Customer ID</th>
                    <th>Customer Name</th>
                    <th>Customer Phone</th>
                    <th>Customer Sex</th>
                    <th>Customer Address</th>
                    <th>Delete</th>
                    <th>Update</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${requestScope.custList}" var="c">
                    <tr>
                        <td>${c.custID}</td>
                        <td>${c.custName}</td>
                        <td>${c.phone}</td>
                        <td>${c.sex}</td>
                        <td>${c.cusAddress}</td>   
                        <td><a href="#" onclick="doDelete('${c.custID}')" class="delete-btn">Delete</a></td>
                        <td><a href="${pageContext.request.contextPath}/UpdateCustomerServlet?custID=${c.custID}" class="update-btn">Update</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <h3 style="color: red">${requestScope.Idexist}</h3>

        <h3 style="color: red">${requestScope.Idexist}</h3>

    </body>
</html>
