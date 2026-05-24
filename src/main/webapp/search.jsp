<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Available Rooms</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74b9ff, #a29bfe);
            margin: 0;
            padding: 0;
            color: #333;
        }

        header {
            background: #2980b9;
            color: white;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h2 {
            margin: 0;
        }

        header a {
            color: white;
            text-decoration: none;
            background: #e74c3c;
            padding: 8px 16px;
            border-radius: 6px;
            transition: background 0.3s;
        }

        header a:hover {
            background: #c0392b;
        }

        main {
            padding: 30px;
        }

        .refresh-btn {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            transition: background 0.3s;
        }

        .refresh-btn:hover {
            background-color: #1e8449;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #2980b9;
            color: white;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        form {
            display: inline-block;
        }

        input[type="text"], input[type="email"], input[type="date"] {
            width: 120px;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin: 3px;
        }

        button[type="submit"] {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #21618c;
        }

        .no-rooms {
            text-align: center;
            padding: 20px;
            color: #555;
            font-style: italic;
        }
    </style>
</head>
<body>

<header>
    <h2>Available Rooms</h2>
    <a href="logout">Logout</a>
</header>

<main>
    <form action="search" method="get">
        <button class="refresh-btn" type="submit">Refresh</button>
    </form>

    <table>
        <tr>
            <th>Room No</th>
            <th>Type</th>
            <th>Price</th>
            <th>Book Room</th>
        </tr>

        <c:choose>
            <c:when test="${not empty rooms}">
                <c:forEach var="r" items="${rooms}">
                    <tr>
                        <td>${r.roomNumber}</td>
                        <td>${r.type}</td>
                        <td>$${r.price}</td>
                        <td>
                            <form action="book" method="post">
                                <input type="hidden" name="roomId" value="${r.id}" />
                                <input type="text" name="name" placeholder="Name" required />
                                <input type="email" name="email" placeholder="Email" required />
                                <input type="text" name="phone" placeholder="Phone" />
                                <input type="date" name="checkin" required />
                                <input type="date" name="checkout" required />
                                <button type="submit">Book</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <tr><td colspan="4" class="no-rooms">No rooms available at the moment.</td></tr>
            </c:otherwise>
        </c:choose>
    </table>
</main>

</body>
</html>
