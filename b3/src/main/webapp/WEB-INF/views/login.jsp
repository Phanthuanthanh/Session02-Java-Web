<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Đăng nhập hệ thống</title>
    <style>
        .login-container {
            width: 300px;
            margin: 100px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-family: Arial, sans-serif;
        }
        .error-msg { color: red; margin-bottom: 10px; font-size: 14px; }
        input { width: 100%; margin-bottom: 10px; padding: 8px; box-sizing: border-box; }
        button { width: 100%; padding: 10px; background-color: #28a745; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>

<div class="login-container">
    <h2>Đăng nhập</h2>

    <%-- Hiển thị thông báo lỗi từ Request Scope (Model) nếu có --%>
    <c:if test="${not empty error}">
        <div class="error-msg">${error}</div>
    </c:if>

    <form action="<c:url value='/login'/>" method="post">
        <label>Tài khoản:</label>
        <input type="text" name="username" placeholder="admin hoặc staff" required>

        <label>Mật khẩu:</label>
        <input type="password" name="password" placeholder="admin123 hoặc staff123" required>

        <button type="submit">Vào hệ thống</button>
    </form>

    <p style="font-size: 12px; color: #666;">Gợi ý: admin/admin123</p>
</div>

</body>
</html>