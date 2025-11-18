<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        /* Background styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        /* Container card */
        .login-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            width: 320px;
            text-align: center;
        }

        h2 {
            color: #fff;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        /* Input fields */
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: none;
            border-radius: 25px;
            background: rgba(255, 255, 255, 0.8);
            outline: none;
            font-size: 15px;
            transition: 0.3s;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            background-color: #fff;
            box-shadow: 0 0 8px rgba(72, 239, 128, 0.6);
        }

        /* Button */
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            background-color: #4CAF50;
            border: none;
            border-radius: 25px;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #3e8e41;
            transform: scale(1.05);
        }

        /* Label and placeholders */
        label {
            display: block;
            text-align: left;
            margin-bottom: 5px;
            color: #f1f1f1;
            font-size: 14px;
        }

        /* Optional icon styles (using Unicode emojis) */
        .input-group {
            position: relative;
        }

        .input-group span {
            position: absolute;
            left: 10px;
            top: 12px;
            font-size: 18px;
            color: #555;
        }

        .input-group input {
            padding-left: 35px;
        }

        .error {
            color: red;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>🔐 User Login</h2>
        <form action="LoginServlet" method="post">
            <div class="input-group">
                <span>👤</span>
                <input type="text" id="txtName" name="txtName" placeholder="Enter Username" required>
            </div>

            <div class="input-group">
                <span>🔒</span>
                <input type="password" id="txtpwd" name="txtpwd" placeholder="Enter Password" required>
            </div>

            <input type="submit" value="Login">
        </form>
    </div>
</body>
</html>
