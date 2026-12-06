
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Courses</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        .course {
            background: white;
            width: 400px;
            margin: 20px auto;
            padding: 20px;
            border-radius: 10px;
        }

        a {
            color: #2563eb;
            margin: 10px;
        }
    </style>
</head>

<body>

    <h2>My Registered Courses</h2>

    <a href="courses">Browse Courses</a>
    <a href="logout">Logout</a>

    <c:if test="${param.success == '1'}">
        <p style="color:green">
            Course registration successful!
        </p>
    </c:if>

    <c:forEach var="course" items="${courses}">

        <div class="course">

            <h3>${course.name}</h3>

            <p>Instructor: ${course.instructor}</p>
            <p>Duration: ${course.duration}</p>

        </div>

    </c:forEach>

    <c:if test="${empty courses}">
        <p>You haven't registered for any courses yet.</p>
    </c:if>

</body>
</html>
