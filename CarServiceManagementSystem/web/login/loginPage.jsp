
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
        <style>
            * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f9;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Center container */
center {
    background-color: #fff;
    padding: 40px;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    width: 100%;
    max-width: 400px;
    margin: 20px;
}

/* Headings */
h1 {
    font-size: 24px;
    color: #333;
    margin-bottom: 20px;
    text-align: center;
}

h3, h4 {
    margin-top: 10px;
    text-align: center;
}

/* Form styling */
form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

input[type="text"] {
    width: 100%;
    padding: 15px 10px;
    border: 1px solid #ddd;
    border-radius: 5px;
    font-size: 16px;
    outline: none;
    transition: border-color 0.3s ease;
    margin-top: -10px;
}

input[type="text"]:focus {
    border-color: #007bff;
}

input[type="submit"] {
    padding: 10px;
      background: linear-gradient(135deg, #2C3E50, #4CA1AF);
    color: #fff;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    margin-bottom: 20px;
}

input[type="submit"]:hover {
    background-color: #0056b3;
}

/* Placeholder styling */
input::placeholder {
    color: #999;
}

/* Error messages */
h3[style="color: red"], h4[style="color: red"] {
    font-size: 14px;
}

/* Spacing between forms */
form + h1 {
    margin-top: 30px;
}

/* Responsive design */
@media (max-width: 480px) {
    center {
        padding: 20px;
        width: 90%;
    }

    h1 {
        font-size: 20px;
    }

    input[type="text"], input[type="submit"] {
        font-size: 14px;
    }
}
        </style>
    </head>
    <body>
   <center>

        <h1 >GARAGE</h1>
        <form action="${pageContext.request.contextPath}/loginCustomerServlet" accept-charset="UTF-8">

           <input type="text" name="name" required="" placeholder="Customer Name"><br>
           <input type="text" name="phone"required="" placeholder="Customer Phone"><br>
            <input type="submit" value="LOGIN">  

        </form>
        <h3 style="color: red">${requestScope.CustomerErr}</h3>
        <h4 style="color: red">${param.customerTimeOut}</h4> 
        <hr><br>
        <h1>Login By Name</h1>
        <form action="${pageContext.request.contextPath}/LoginStaffServlet">
            <p> <input type="text" name="txtname" placeholder="Mechanics Name or Sale Name"> </p>
            <p><input type="submit" value="Login" ></p>
        </form>
        <h3 style="color: red">${requestScope.StaffError}</h3>
        <h4 style="color: red">${param.timeOut}</h4>

    </center>
        
        
      
        
</body>
</html>
