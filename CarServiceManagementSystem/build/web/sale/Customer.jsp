<%-- 
    Document   : Customer
    Created on : Mar 11, 2025, 8:17:21 AM
    Author     : tdinh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>

        <style>
            /* Tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h1, h2 {
                color: #2C3E50;
            }

            /* Container của form */
            .form-container {
                width: 50%;
                margin: 20px auto;
                padding: 20px;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                border-radius: 8px;
            }

            /* Ô input */
            form input {
                width: 90%;
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
            }

            /* Nút submit */
            form input[type="submit"] {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
                border: none;
                cursor: pointer;
                font-weight: bold;
                padding: 10px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            form input[type="submit"]:hover {
                background: #ffcc00;
                color: #2C3E50;
            }

            /* Bảng danh sách khách hàng */
            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            table, th, td {
                border: 1px solid #ddd;
                text-align: center;
                padding: 10px;
            }

            th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            /* Link */
            a {
                text-decoration: none;
                font-weight: bold;
                color: #007bff;
            }

            a:hover {
                color: #ffcc00;
            }

        </style>
    </head>
    <body>
        <h1>Sales Dashboard</h1>

        <form action="CustomerController" method="post">
            <input type="hidden" name="action" value="search">
            Search by Name: <input type="text" name="searchName">
            <input type="submit" value="Search">
        </form>

        <h2>Add New Customer</h2>
        <form action="CustomerController" method="post">
            <input type="hidden" name="action" value="create">
            Name: <input type="text" name="custName" required><br>
            Phone: <input type="text" name="phone"><br>
            Sex: <input type="text" name="sex"><br>
            Address: <input type="text" name="cusAddress"><br>
            <input type="submit" value="Add Customer">
        </form>


        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Sex</th>
                <th>Address</th>
                <th>Actions</th>
            </tr>
            <c:forEach items="${customers}" var="customer">
                <tr>
                    <td>${customer.custID}</td>
                    <td>${customer.custName}</td>
                    <td>${customer.phone}</td>
                    <td>${customer.sex}</td>
                    <td>${customer.cusAddress}</td>
                    <td>
                        <a href="CustomerController?action=delete&custID=${customer.custID}">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </body>
</html>
