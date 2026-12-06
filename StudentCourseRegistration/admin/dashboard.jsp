<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        table {
            width: 90%;
            margin: 25px auto;
            background: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
        }

        th {
            background: #2563eb;
            color: white;
        }

        input {
            padding: 8px;
            margin: 5px;
        }

        button {
            padding: 8px 15px;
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

    <h2>Admin Dashboard</h2>

    <a href="../logout">Logout</a>

    <h3>Add New Course</h3>

    <form action="${pageContext.request.contextPath}" method="post">

        <input type="hidden" name="action" value="add">

        <input type="text" name="name"
               placeholder="Course Name" required>

        <input type="text" name="instructor"
               placeholder="Instructor" required>

        <input type="text" name="duration"
               placeholder="Duration" required>

        <input type="number" name="totalSeats"
               placeholder="Total Seats" min="1" required>

        <button type="submit">Add Course</button>

    </form>

    <h3>Manage Courses</h3>

    <table>
        <tr>
            <th>ID</th>
            <th>Course</th>
            <th>Instructor</th>
            <th>Duration</th>
            <th>Total Seats</th>
            <th>Available Seats</th>
            <th>Actions</th>
        </tr>

        <c:forEach var="course" items="${courses}">

            <tr>
                <td>${course.id}</td>
                <td>${course.name}</td>
                <td>${course.instructor}</td>
                <td>${course.duration}</td>
                <td>${course.totalSeats}</td>
                <td>${course.availableSeats}</td>

                <td>

                    <form action="${pageContext.request.contextPath}/admin" method="post">
                        <input type="hidden" name="action"
                               value="delete">

                        <input type="hidden" name="id"
                               value="${course.id}">

                        <button type="submit">Delete</button>
                    </form>

                </td>
            </tr>

        </c:forEach>

    </table>

    <h3>Course Registration Report</h3>

    <table>
        <tr>
            <th>Course Name</th>
            <th>Total Registrations</th>
        </tr>

        <c:forEach var="entry" items="${report}">
            <tr>
                <td>${entry.key}</td>
                <td>${entry.value}</td>
            </tr>
        </c:forEach>

    </table>

</body>
</html>
