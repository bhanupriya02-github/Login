<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Successful</title>

<!-- Redirect after 4 seconds -->
<meta http-equiv="refresh" content="4;url=https://infopine.com/">

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #ACB6E5);
        text-align: center;
        padding-top: 100px;
        color: #333;
    }
    .card {
        display: inline-block;
        background: white;
        padding: 40px 60px;
        border-radius: 15px;
        box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
        animation: fadeIn 1s ease-in-out;
    }
    h1 {
        color: #28a745;
        font-size: 2.2em;
    }
    p {
        font-size: 1.1em;
        color: #555;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="card">
        <h1>✅ Login Successful</h1>
        <h2>Welcome, <%= request.getParameter("txtName") %>!</h2>
        <p>You will be redirected to <strong>Infopine</strong> shortly...</p>
    </div>
</body>
</html>
