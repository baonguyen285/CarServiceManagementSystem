<%-- 
    Document   : CreateInvoice
    Created on : Mar 11, 2025, 11:01:57 PM
    Author     : Admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sales Invoice Page</title>

        <style>
            /* Căn chỉnh tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h2, h3 {
                color: #2C3E50;
            }



            /* Bảng hiển thị danh sách */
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

            /* Form Container */
            .invoice-form {
                width: 50%;
                margin: auto;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
                background-color: #f9f9f9;
            }

            /* Căn chỉnh label và input theo hàng ngang */
            .form-group {
                display: flex;
                align-items: center;
                gap: 10px; /* Giữ khoảng cách cố định giữa label và input */
                margin-bottom: 15px;
            }

            /* Đảm bảo tất cả label có cùng độ dài */
            .form-group label {
                min-width: 180px; /* Giữ kích thước label cố định để không bị thụt vào */
                text-align: right; /* Căn phải để chữ đều nhau */
                font-weight: bold;
            }

            /* Ô nhập dữ liệu */
            .form-group input,
            .form-group select {
                flex: 1; /* Tự động chiếm hết phần còn lại */
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 16px;
            }

            /* Button */
            .btn-submit {
                width: 90%;
                margin-top: 15px;
                padding: 10px;
                border: none;
                cursor: pointer;
                background-color: #4CAF50;
                color: white;
                font-size: 16px;
                border-radius: 5px;
            }

            .btn-submit:hover {
                background-color: #388E3C;
            }


            /* Button */
            .btn-submit {
                width: 100%;
                margin-top: 15px;
                padding: 10px;
                border: none;
                cursor: pointer;
                background-color: #4CAF50;
                color: white;
                font-size: 16px;
                border-radius: 5px;
            }

            .btn-submit:hover {
                background-color: #388E3C;
            }


            /* Button */
            .btn-submit {
                width: 20%;
                margin-top: 15px;
                padding: 10px;
                border: none;
                cursor: pointer;
                background-color: #4CAF50;
                color: white;
                font-size: 16px;
                border-radius: 5px;
            }

            .btn-submit:hover {
                background-color: #388E3C;
            }

        </style>
    </head>
    <body>
        <jsp:include page="saleDashBoard.jsp"/>
        <h3 style="color: greenyellow">${requestScope.success}</h3>
        <h3 style="color: red">${requestScope.error}</h3>

        <form action="${pageContext.request.contextPath}/CreateInvoiceServlet" accept-charset="UTF-8" class="invoice-form">
            <h2>Create Invoice</h2>

            <div class="form-group">
                <label for="invoiceID">Invoice ID</label>
                <input type="text" id="invoiceID" name="invoiceID" placeholder="Enter Invoice ID" required>
            </div>

            <div class="form-group">
                <label for="invoiceDate">Invoice Date</label>
                <input type="text" id="invoiceDate" name="invoiceDate" placeholder="Enter Invoice Date (YYYY/MM/DD)" required>
            </div>

            <div class="form-group">
                <label for="saleID">Sale ID</label>
                <input type="text" id="saleID" name="saleID" required readonly value="${sessionScope.saleLogin.salesID}">
            </div>

            <div class="form-group">
                <label for="carID">Car ID</label>
                <input type="text" id="carID" name="carID" placeholder="Enter Car ID" required>
            </div>

            <div class="form-group">
                <label for="custID">Customer ID</label>
                <input type="text" id="custID" name="custID" placeholder="Enter Customer ID" required>
            </div>

            <div class="form-group">
                <label for="process">Process:</label>
                <select name="process" id="process" required>
                    <option value="Process">Processed</option>
                    <option value="In Process">In Process</option>
                </select>
            </div>

            <input type="submit" value="Create Invoice" class="btn-submit">
        </form>

        <h2>Sales Invoice List</h2>

        <c:choose>
            <c:when test="${not empty listInvoice}">
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Invoice ID</th>
                            <th>Date</th>
                            <th>Salesperson ID</th>
                            <th>Car ID</th>
                            <th>Customer ID</th>
                            <th>Process</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="c" items="${requestScope.listInvoice}">
                            <tr>
                                <td>${c.invoiceID}</td>
                                <td>${c.invoiceDate}</td>
                                <td>${c.salesID}</td>
                                <td>${c.carID}</td>
                                <td>${c.custID}</td>
                                <td>${c.invoiceProcess}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>

            <c:otherwise>
                <h3>No data available</h3>
            </c:otherwise>
        </c:choose>
    </tbody>
</table>

</body>
</html>
