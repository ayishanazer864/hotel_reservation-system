<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Hotel Reservation System</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5fa, #2980b9);
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #fff;
        }
        h1 {
            margin-bottom: 20px;
            font-size: 32px;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.3);
        }
        a {
            text-decoration: none;
            background-color: #fff;
            color: #2980b9;
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        a:hover {
            background-color: #2980b9;
            color: #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        footer {
            position: absolute;
            bottom: 15px;
            font-size: 14px;
            opacity: 0.8;
        }
    </style>
</head>
<body>
    <h1>Welcome to Hotel Reservation System</h1>
    <a href="login.jsp">Go to Login</a>

    <footer>
        &copy; <%= java.time.Year.now() %> Hotel Reservation System
    </footer>
</body>
</html>
