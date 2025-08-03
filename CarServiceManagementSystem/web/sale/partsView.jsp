<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Parts Management</title>


        <script type="text/javascript">
            function doDelete(partID) {
                if (confirm("Are you sure you want to delete part with ID: " + partID + "?")) {
                    window.location.href = "${pageContext.request.contextPath}/DeletePartServlet?partId=" + partID;
                }
            }
        </script>

        <style>
            /* Container */
            .container {
                width: 80%;
                margin: auto;
                padding: 20px;
            }

            /* Table */
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            table th, table td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: center;
            }

            table th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            /* Input fields */
            input[type="text"], input[type="submit"] {
                padding: 8px;
                margin-top: 5px;
            }

            input[type="submit"] {
                background: #2C3E50;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
            }

            input[type="submit"]:hover {
                background: #4CA1AF;
            }

            /* Buttons */
            .btn {
                text-decoration: none;
                padding: 8px 12px;
                border-radius: 5px;
                font-weight: bold;
                transition: 0.3s;
            }

            .btn-update {
                background: #4CAF50;
                color: white;
            }

            .btn-delete {
                background: #E74C3C;
                color: white;
                border: none;
                padding: 8px 12px;
                cursor: pointer;
            }

            .btn-delete:hover {
                background: #C0392B;
            }

            /* Success & Error Messages */
            .success-msg {
                color: green;
            }

            .error-msg {
                color: red;
            }

            .empty-msg {
                color: gray;
                font-size: 18px;
                text-align: center;
            }

            /* Căn giữa nội dung */
            h2 {
                text-align: center;
                color: #2C3E50;
            }

            /* Form tìm kiếm */
            .search-form {
                display: flex;
                justify-content: center;
                gap: 8px;
                margin: 10px auto;
            }

            .search-form input[type="text"] {
                padding:10px;
                width: 300px;
                border: 1px solid #ccc;
                border-radius: 3px;
                font-size: 15px;
            }

            .search-form input[type="submit"] {
                background: #007bff;
                color: white;
                border: none;
                cursor: pointer;
                font-size: 16px;
                padding: 10px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            .search-form input[type="submit"]:hover {
                background: #0056b3;
            }

            /* Nút Add Part */
            .add-part {
                display: inline-block;
                text-decoration: none;
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
                padding: 10px 17px;
                border-radius: 5px;
                font-size: 13px;
                font-weight: bold;
                transition: 0.3s;
            }

            .add-part:hover {
                background: #ffcc00;
                color: #2C3E50;
            }

            /* Thông báo */
            .success-msg {
                color: green;
                text-align: center;
            }

            .error-msg {
                color: red;
                text-align: center;
            }

        </style>
    </head>
    <body>

        <jsp:include page="saleDashBoard.jsp" />

        <div class="container">
            <h2>Parts Management</h2>

            <!-- Form tìm kiếm -->
            <form action="${pageContext.request.contextPath}/SearchPartServlet" method="POST" accept-charset="UTF-8" class="search-form">
                <input type="text" placeholder="Search Part Name" name="search" value="${param.search}">
                <input type="submit" value="Search">
            </form>

            <!-- Nút Add Part -->
            <h3><a href="${pageContext.request.contextPath}/sale/addPart.jsp" class="btn add-part">Add Part</a></h3>

            <!-- Hiển thị thông báo -->
            <h3 class="success-msg">${requestScope.success}</h3>
            <h3 class="error-msg">${requestScope.error}</h3>
            <c:choose>
                <c:when test="${not empty partList}">
                    <table>
                        <thead>
                            <tr>
                                <th>Part ID</th>
                                <th>Part Name</th>
                                <th>Purchase Price</th>
                                <th>Retail Price</th>
                                <th>Update</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="part" items="${partList}">
                                <tr>
                                    <td>${part.partID}</td>
                                    <td>${part.partName}</td>
                                    <td>${part.purchasePrice}</td>
                                    <td>${part.retailPrice}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/UpdatePartServlet?partId=${part.partID}" class="btn btn-update">Update</a>
                                    </td>
                                    <td>
                                        <button type="button" class="btn btn-delete" onclick="doDelete('${part.partID}')">Delete</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <p class="empty-msg">No parts available.</p>
                </c:otherwise>
            </c:choose>
        </div>

    </body>
</html>
