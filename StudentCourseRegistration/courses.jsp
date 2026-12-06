
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Available Courses</title>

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

        button {
            padding: 10px 20px;
            background: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
        }

        a {
            margin: 10px;
            color: #2563eb;
        }
    </style>
</head>

<body>

    <h2>Available Courses</h2>

    <p>Welcome, ${sessionScope.student.name}!</p>

    <a href="mycourses">My Courses</a>
    <a href="logout">Logout</a>

    <c:if test="${param.error == '1'}">
        <p style="color:red">
            Registration failed! Course may be full or already registered.
        </p>
    </c:if>

    <c:forEach var="course" items="${courses}">

        <div class="course">

            <h3>${course.name}</h3>

            <p>Instructor: ${course.instructor}</p>
            <p>Duration: ${course.duration}</p>
            <p>Available Seats: ${course.availableSeats}</p>

            <form action="course-register" method="post">

                <input type="hidden" name="courseId"
                       value="${course.id}">

                <button type="submit">Register</button>

            </form>

        </div>

    </c:forEach>

    <c:if test="${empty courses}">
        <p>No courses currently available.</p>
    </c:if>

</body>
</html>
