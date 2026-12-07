
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login | Student Portal</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #172554, #312e81, #4338ca);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            width: 100%;
            max-width: 420px;
            padding: 40px 35px;
            border-radius: 18px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
        }

        .brand {
            text-align: center;
            font-size: 22px;
            font-weight: 800;
            color: #312e81;
            margin-bottom: 28px;
            letter-spacing: 0.5px;
        }

        .brand span {
            color: #6366f1;
        }

        .icon {
            width: 65px;
            height: 65px;
            background: #eef2ff;
            border-radius: 18px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
        }

        h2 {
            text-align: center;
            color: #1e1b4b;
            font-size: 26px;
            margin-bottom: 9px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            font-size: 14px;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 19px;
        }

        label {
            display: block;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            font-size: 14px;
            outline: none;
            transition: 0.2s;
        }

        input:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.12);
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 7px;
            background: linear-gradient(135deg, #4338ca, #6366f1);
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.25s;
        }

        button:hover {
            background: linear-gradient(135deg, #3730a3, #4f46e5);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(79, 70, 229, 0.2);
        }

        .message {
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
            text-align: center;
        }

        .success {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
        }

        .error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: #64748b;
            font-size: 14px;
        }

        .register-link a {
            color: #4338ca;
            font-weight: 700;
            text-decoration: none;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .footer {
            text-align: center;
            color: #94a3b8;
            font-size: 11px;
            margin-top: 25px;
        }

        @media (max-width: 480px) {
            .container {
                padding: 32px 23px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="brand">
            STUDENT<span>PORTAL</span>
        </div>

        <div class="icon">🎓</div>

        <h2>Welcome Back!</h2>

        <p class="subtitle">
            Sign in to continue your learning journey.
        </p>


        <c:if test="${not empty param.success}">

            <div class="message success">
                Registration successful! Please login.
            </div>

        </c:if>


        <c:if test="${not empty error}">

            <div class="message error">
                ${error}
            </div>

        </c:if>


        <form action="login" method="post">

            <div class="form-group">

                <label>Email Address</label>

                <input type="email"
                       name="email"
                       placeholder="Enter your email address"
                       required>

            </div>


            <div class="form-group">

                <label>Password</label>

                <input type="password"
                       name="password"
                       placeholder="Enter your password"
                       required>

            </div>


            <button type="submit">
                Login to Portal →
            </button>

        </form>


        <div class="register-link">

            New student?
            <a href="register.jsp">Create an account</a>

        </div>


        <div class="footer">
            Student Course Registration System
        </div>

    </div>

</body>
</html>
