<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - SecureAuthApp</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #2980b9, #2c3e50);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: #ffffff;
            padding: 40px 50px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
            width: 380px;
            text-align: center;
        }
        .icon {
            width: 60px;
            height: 60px;
            background-color: #e8f8f0;
            color: #27ae60;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            margin: 0 auto 20px;
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 8px;
            font-size: 22px;
        }
        p.subtitle {
            color: #7f8c8d;
            margin-bottom: 30px;
            font-size: 14px;
        }
        .info-box {
            background-color: #f4f6f8;
            border-radius: 6px;
            padding: 15px;
            margin-bottom: 25px;
            text-align: left;
            font-size: 14px;
            color: #2c3e50;
        }
        .info-box span {
            color: #7f8c8d;
        }
        .btn-logout {
            display: inline-block;
            width: 100%;
            padding: 12px;
            background-color: #e74c3c;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            text-decoration: none;
            box-sizing: border-box;
            cursor: pointer;
        }
        .btn-logout:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <%
        if (session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    <div class="container">
        <div class="icon">&#10003;</div>
        <h1>Welcome, <%= session.getAttribute("username") %>!</h1>
        <p class="subtitle">You are securely logged in</p>
        <div class="info-box">
            <span>Logged in as:</span> <%= session.getAttribute("username") %><br/>
            <span>User ID:</span> <%= session.getAttribute("userId") %>
        </div>
        <a href="logout" class="btn-logout">Logout</a>
    </div>
</body>
</html>