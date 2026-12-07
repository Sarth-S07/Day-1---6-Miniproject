
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Student Course Registration</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f1f4fa;
            color: #253047;
        }

        /* Sidebar */

        .sidebar {
            width: 245px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: linear-gradient(180deg, #172554, #312e81, #4338ca);
            color: white;
            padding: 30px 20px;
        }

        .brand {
            font-size: 21px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .brand-subtitle {
            color: #c7d2fe;
            font-size: 12px;
            margin-bottom: 45px;
        }

        .nav-label {
            font-size: 11px;
            color: #a5b4fc;
            letter-spacing: 1.5px;
            margin: 25px 10px 12px;
        }

        .nav-item {
            display: block;
            padding: 13px 15px;
            margin-bottom: 8px;
            border-radius: 9px;
            color: #e0e7ff;
            text-decoration: none;
            font-size: 14px;
            transition: 0.2s;
        }

        .nav-item:hover,
        .nav-item.active {
            background: rgba(255,255,255,0.17);
            color: white;
        }

        .sidebar-footer {
            position: absolute;
            bottom: 30px;
            left: 20px;
            right: 20px;
            font-size: 12px;
            color: #c7d2fe;
            line-height: 1.7;
        }

        /* Main Content */

        .main {
            margin-left: 245px;
            padding: 32px 38px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .welcome h1 {
            font-size: 27px;
            color: #172554;
        }

        .welcome p {
            color: #7b8498;
            margin-top: 7px;
            font-size: 14px;
        }

        .admin-badge {
            background: #e0e7ff;
            color: #4338ca;
            padding: 10px 17px;
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
        }

        /* Notifications */

        .success, .error {
            padding: 14px 18px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            border-left: 4px solid #22c55e;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            border-left: 4px solid #ef4444;
        }

        /* Statistic Cards */

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 23px;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(30, 41, 59, 0.05);
            border-bottom: 4px solid;
        }

        .stat-card.blue {
            border-color: #3b82f6;
        }

        .stat-card.purple {
            border-color: #8b5cf6;
        }

        .stat-card.green {
            border-color: #10b981;
        }

        .stat-card p {
            font-size: 13px;
            color: #7b8498;
            margin-bottom: 12px;
        }

        .stat-card h2 {
            font-size: 28px;
            color: #172554;
        }

        /* General Panels */

        .panel {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 28px;
            box-shadow: 0 4px 18px rgba(30, 41, 59, 0.05);
        }

        .panel-heading {
            margin-bottom: 22px;
        }

        .panel-heading h2 {
            color: #172554;
            font-size: 19px;
        }

        .panel-heading p {
            color: #8a93a5;
            font-size: 13px;
            margin-top: 6px;
        }

        /* Add Course Form */

        .course-form {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 17px;
        }

        .form-group {
            text-align: left;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #dce2ed;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            background: #fafbff;
        }

        .form-group input:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 3px rgba(99,102,241,0.12);
        }

        .submit-area {
            grid-column: 1 / -1;
            text-align: right;
        }

        .add-btn {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(79,70,229,0.25);
        }

        /* Tables */

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        th {
            background: #f1f5ff;
            color: #475569;
            text-align: left;
            padding: 15px 13px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px 13px;
            border-bottom: 1px solid #edf0f6;
            font-size: 13px;
            color: #475569;
        }

        tr:hover td {
            background: #fafbff;
        }

        .course-name {
            font-weight: 600;
            color: #1e293b;
        }

        .id-badge {
            background: #e0e7ff;
            color: #4338ca;
            padding: 5px 9px;
            border-radius: 6px;
            font-size: 12px;
        }

        .seat-badge {
            background: #dcfce7;
            color: #166534;
            padding: 5px 9px;
            border-radius: 6px;
        }

        .delete-btn {
            background: #fee2e2;
            color: #dc2626;
            border: none;
            padding: 8px 13px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: 600;
        }

        .delete-btn:hover {
            background: #fecaca;
        }

        .empty-message {
            text-align: center;
            padding: 25px;
            color: #94a3b8;
        }

        /* Responsive */

        @media (max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                padding: 25px 20px;
            }

            .stats {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            .sidebar-footer {
                display: none;
            }

            .main {
                margin-left: 0;
                padding: 20px 14px;
            }

            .course-form {
                grid-template-columns: 1fr;
            }

            .submit-area {
                text-align: left;
            }
        }
    </style>
</head>

<body>

<%
    String message = (String) session.getAttribute("message");
    String error = (String) session.getAttribute("error");

    if (message != null) {
%>
    <div style="display:none"></div>
<%
    }
%>

<!-- Sidebar -->

<div class="sidebar">

    <div class="brand">STUDENT PORTAL</div>
    <div class="brand-subtitle">COURSE MANAGEMENT SYSTEM</div>

    <div class="nav-label">MAIN MENU</div>

    <a href="${pageContext.request.contextPath}/admin"
       class="nav-item active">▦ &nbsp; Dashboard</a>

    <a href="#add-course" class="nav-item">＋ &nbsp; Add Course</a>

    <a href="#manage-courses" class="nav-item">▤ &nbsp; Manage Courses</a>

    <a href="#reports" class="nav-item">▥ &nbsp; Reports</a>

    <div class="sidebar-footer">
        <div>Admin Panel</div>
        <div>Academic Year 2026–2027</div>
    </div>

</div>


<!-- Main Content -->

<div class="main">

    <div class="topbar">

        <div class="welcome">
            <h1>Admin Dashboard</h1>
            <p>Manage courses and monitor student registrations.</p>
        </div>

        <div>
            <span class="admin-badge">● Administrator</span>
            &nbsp;
            <a href="${pageContext.request.contextPath}/logout"
               style="color:#dc2626; text-decoration:none; font-size:13px;">
                Logout
            </a>
        </div>

    </div>


    <!-- Notifications -->

    <% if (message != null) { %>
        <div class="success">
            ✓ <%= message %>
        </div>
    <% session.removeAttribute("message"); } %>

    <% if (error != null) { %>
        <div class="error">
            ⚠ <%= error %>
        </div>
    <% session.removeAttribute("error"); } %>


    <!-- Statistics -->

    <div class="stats">

        <div class="stat-card blue">
            <p>COURSE MANAGEMENT</p>
            <h2>${courses.size()}</h2>
            <p>Total available courses</p>
        </div>

        <div class="stat-card purple">
            <p>REGISTRATION REPORT</p>
            <h2>${report.size()}</h2>
            <p>Courses represented in report</p>
        </div>

        <div class="stat-card green">
            <p>ADMIN ACCESS</p>
            <h2>Active</h2>
            <p>Management panel status</p>
        </div>

    </div>


    <!-- Add Course -->

    <div class="panel" id="add-course">

        <div class="panel-heading">
            <h2>＋ Add New Course</h2>
            <p>Enter the course details to add it to the registration portal.</p>
        </div>

        <form action="${pageContext.request.contextPath}/admin"
              method="post" class="course-form">

            <input type="hidden" name="action" value="add">

            <div class="form-group">
                <label>Course Name</label>
                <input type="text" name="name"
                       placeholder="e.g. Java Programming" required>
            </div>

            <div class="form-group">
                <label>Instructor Name</label>
                <input type="text" name="instructor"
                       placeholder="Enter instructor name" required>
            </div>

            <div class="form-group">
                <label>Course Duration</label>
                <input type="text" name="duration"
                       placeholder="e.g. 6 Months" required>
            </div>

            <div class="form-group">
                <label>Total Seats</label>
                <input type="number" name="totalSeats"
                       placeholder="Enter seat capacity"
                       min="1" required>
            </div>

            <div class="submit-area">
                <button type="submit" class="add-btn">
                    + Add Course
                </button>
            </div>

        </form>

    </div>


    <!-- Manage Courses -->

    <div class="panel" id="manage-courses">

        <div class="panel-heading">
            <h2>Course Management</h2>
            <p>View and manage all courses currently in the system.</p>
        </div>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>ID</th>
                    <th>Course Name</th>
                    <th>Instructor</th>
                    <th>Duration</th>
                    <th>Total Seats</th>
                    <th>Available Seats</th>
                    <th>Action</th>
                </tr>

                <c:forEach var="course" items="${courses}">

                    <tr>
                        <td><span class="id-badge">${course.id}</span></td>

                        <td class="course-name">${course.name}</td>

                        <td>${course.instructor}</td>

                        <td>${course.duration}</td>

                        <td>${course.totalSeats}</td>

                        <td>
                            <span class="seat-badge">
                                ${course.availableSeats}
                            </span>
                        </td>

                        <td>
                            <form action="${pageContext.request.contextPath}/admin"
                                  method="post">

                                <input type="hidden" name="action"
                                       value="delete">

                                <input type="hidden" name="id"
                                       value="${course.id}">

                                <button type="submit" class="delete-btn">
                                    Delete
                                </button>

                            </form>
                        </td>
                    </tr>

                </c:forEach>

                <c:if test="${empty courses}">
                    <tr>
                        <td colspan="7" class="empty-message">
                            No courses have been added yet.
                        </td>
                    </tr>
                </c:if>

            </table>

        </div>

    </div>


    <!-- Registration Report -->

    <div class="panel" id="reports">

        <div class="panel-heading">
            <h2>Course Registration Report</h2>
            <p>Overview of student registrations for each course.</p>
        </div>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>Course Name</th>
                    <th>Total Registrations</th>
                </tr>

                <c:forEach var="entry" items="${report}">
                    <tr>
                        <td class="course-name">${entry.key}</td>
                        <td>${entry.value}</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty report}">
                    <tr>
                        <td colspan="2" class="empty-message">
                            No registration records available.
                        </td>
                    </tr>
                </c:if>

            </table>

        </div>

    </div>

</div>

</body>
</html>
