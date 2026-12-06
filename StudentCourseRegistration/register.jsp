
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        .container {
            background: white;
            width: 350px;
            margin: 70px auto;
            padding: 25px;
            border-radius: 10px;
        }

        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
        }

        button {
            padding: 10px 25px;
            background: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
        }

        a {
            color: #2563eb;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Student Registration</h2>

    <c:if test="${not empty error}">
        <p style="color:red">${error}</p>
    </c:if>

    <form action="register" method="post">

        <input type="text" name="name"
               placeholder="Full Name" required>

        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="password" name="password"
               placeholder="Password" required>

        <input type="text" name="mobile"
               placeholder="Mobile Number" required>

        <button type="submit">Register</button>

    </form>

    <p>Already registered? <a href="login.jsp">Login</a></p>

</div>

</body>
</html>
