<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - SecureAuthApp</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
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
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 350px;
        }
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 5px;
        }
        p.subtitle {
            color: #7f8c8d;
            text-align: center;
            margin-bottom: 25px;
            font-size: 14px;
        }
        .msg {
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            font-size: 14px;
            text-align: center;
        }
        .msg-success {
            background-color: #e8f8f0;
            color: #27ae60;
            border: 1px solid #27ae60;
        }
        .msg-error {
            background-color: #fdecea;
            color: #c0392b;
            border: 1px solid #c0392b;
        }
        label {
            display: block;
            margin-bottom: 6px;
            color: #2c3e50;
            font-size: 14px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
        }
        input:focus {
            outline: none;
            border-color: #2980b9;
        }
        .hint {
            font-size: 12px;
            color: #95a5a6;
            margin-top: -14px;
            margin-bottom: 18px;
        }
        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #2980b9;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-submit:hover {
            opacity: 0.9;
        }
        .footer-link {
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #7f8c8d;
        }
        .footer-link a {
            color: #2980b9;
            text-decoration: none;
        }
        .footer-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Create Account</h1>
        <p class="subtitle">Register to get started</p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="msg msg-error"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="register" method="post">
            <label>Username</label>
            <input type="text" name="username" required />

            <label>Email</label>
            <input type="email" name="email" required />

            <label>Password</label>
            <input type="password" name="password" required />
            <div class="hint">Min 8 characters, with uppercase, lowercase, digit &amp; special character</div>

            <button type="submit" class="btn-submit">Register</button>
        </form>

        <p class="footer-link">Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>