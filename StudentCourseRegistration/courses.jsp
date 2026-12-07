
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Available Courses | Student Portal</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f3f5fb;
            color: #1e293b;
            min-height: 100vh;
        }

        /* Navigation */
        .navbar {
            background: linear-gradient(135deg, #172554, #312e81, #4338ca);
            color: white;
            padding: 20px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(30, 41, 99, 0.2);
        }

        .brand {
            font-size: 23px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .brand span {
            color: #a5b4fc;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .nav-links a {
            text-decoration: none;
            color: white;
            padding: 10px 17px;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
        }

        .nav-links a:hover {
            background: rgba(255,255,255,0.15);
        }

        .nav-links .logout {
            background: #ef4444;
        }

        .nav-links .logout:hover {
            background: #dc2626;
        }

        /* Main content */
        .container {
            max-width: 1200px;
            margin: auto;
            padding: 40px 25px;
        }

        .welcome-section {
            background: linear-gradient(135deg, #312e81, #4f46e5);
            color: white;
            padding: 32px;
            border-radius: 18px;
            margin-bottom: 35px;
            box-shadow: 0 8px 25px rgba(79, 70, 229, 0.15);
        }

        .welcome-section h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .welcome-section p {
            color: #e0e7ff;
            font-size: 15px;
        }

        .section-heading {
            margin-bottom: 22px;
        }

        .section-heading h2 {
            font-size: 23px;
            color: #1e1b4b;
            margin-bottom: 6px;
        }

        .section-heading p {
            color: #64748b;
            font-size: 14px;
        }

        /* Course grid */
        .course-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 24px;
        }

        .course-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
            transition: 0.25s;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(49, 46, 129, 0.12);
            border-color: #c7d2fe;
        }

        .course-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #eef2ff;
            color: #4338ca;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            margin-bottom: 18px;
        }

        .course-card h3 {
            font-size: 19px;
            color: #1e1b4b;
            margin-bottom: 17px;
        }

        .course-info {
            color: #64748b;
            font-size: 14px;
            margin-bottom: 11px;
        }

        .course-info strong {
            color: #334155;
        }

        .seats {
            display: inline-block;
            margin: 8px 0 18px;
            padding: 7px 12px;
            background: #ecfdf5;
            color: #047857;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .register-btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(135deg, #4338ca, #6366f1);
            color: white;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.25s;
        }

        .register-btn:hover {
            background: linear-gradient(135deg, #3730a3, #4f46e5);
            transform: translateY(-1px);
        }

        /* Error message */
        .alert {
            padding: 15px 18px;
            border-radius: 10px;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .alert-error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }

        /* Empty state */
        .empty-state {
            background: white;
            text-align: center;
            padding: 55px 20px;
            border-radius: 15px;
            border: 1px solid #e2e8f0;
        }

        .empty-state .empty-icon {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .empty-state h3 {
            color: #1e1b4b;
            margin-bottom: 8px;
        }

        .empty-state p {
            color: #64748b;
            font-size: 14px;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 25px;
            color: #94a3b8;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 18px 5%;
            }

            .brand {
                font-size: 20px;
            }

            .container {
                padding: 25px 16px;
            }

            .welcome-section {
                padding: 25px 20px;
            }

            .welcome-section h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

    <nav class="navbar">

        <div class="brand">
            STUDENT<span>PORTAL</span>
        </div>

        <div class="nav-links">
            <a href="courses">Available Courses</a>
            <a href="mycourses">My Courses</a>
            <a href="logout" class="logout">Logout</a>
        </div>

    </nav>


    <main class="container">

        <section class="welcome-section">

            <h1>Welcome, ${sessionScope.student.name}!</h1>

            <p>
                Explore available courses, discover new opportunities
                and take the next step in your learning journey.
            </p>

        </section>


        <c:if test="${param.error == '1'}">

            <div class="alert alert-error">
                Registration failed! The course may be full
                or you may already be registered.
            </div>

        </c:if>


        <div class="section-heading">

            <h2>Explore Courses</h2>

            <p>Choose a course that matches your interests.</p>

        </div>


        <c:choose>

            <c:when test="${not empty courses}">

                <div class="course-grid">

                    <c:forEach var="course" items="${courses}">

                        <div class="course-card">

                            <div class="course-icon">
                                📚
                            </div>

                            <h3>${course.name}</h3>

                            <p class="course-info">
                                Instructor:
                                <strong>${course.instructor}</strong>
                            </p>

                            <p class="course-info">
                                Duration:
                                <strong>${course.duration}</strong>
                            </p>

                            <div class="seats">
                                ${course.availableSeats} Seats Available
                            </div>

                            <form action="course-register" method="post">

                                <input type="hidden"
                                       name="courseId"
                                       value="${course.id}">

                                <button type="submit" class="register-btn">
                                    Register for Course →
                                </button>

                            </form>

                        </div>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="empty-state">

                    <div class="empty-icon">📭</div>

                    <h3>No Courses Available</h3>

                    <p>
                        There are currently no courses with available seats.
                        Please check again later.
                    </p>

                </div>

            </c:otherwise>

        </c:choose>

    </main>


    <footer>
        Student Course Registration System
    </footer>

</body>
</html>
