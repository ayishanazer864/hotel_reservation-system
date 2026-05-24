<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Welcome | My Booking App</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74b9ff, #a29bfe);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #fff;
    }

    .container {
        text-align: center;
        background: rgba(255, 255, 255, 0.1);
        padding: 50px 40px;
        border-radius: 16px;
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
        backdrop-filter: blur(8px);
        width: 380px;
        animation: fadeIn 1s ease-in;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-15px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h1 {
        margin-bottom: 15px;
        font-size: 28px;
    }

    p {
        font-size: 16px;
        margin-bottom: 25px;
    }

    .btn {
        display: inline-block;
        padding: 12px 25px;
        margin: 8px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 500;
        cursor: pointer;
        transition: background 0.3s, transform 0.2s;
    }

    .btn-login {
        background-color: #0984e3;
        color: white;
    }

    .btn-login:hover {
        background-color: #0652dd;
        transform: scale(1.05);
    }

    .btn-signup {
        background-color: #6c5ce7;
        color: white;
    }

    .btn-signup:hover {
        background-color: #4834d4;
        transform: scale(1.05);
    }

    footer {
        position: absolute;
        bottom: 10px;
        font-size: 13px;
        color: rgba(255, 255, 255, 0.8);
    }
</style>
</head>
<body>

<div class="container">
    <h1>Welcome to My Booking App</h1>
    <p>Book your slots, manage your schedule, and explore easily.</p>

    <button class="btn btn-login" onclick="window.location.href='login.jsp'">Login</button>
    <button class="btn btn-signup" onclick="window.location.href='signup.jsp'">Sign Up</button>
</div>

<footer>
    &copy; <%= java.time.Year.now() %> My Booking App. All rights reserved.
</footer>

</body>
</html>
