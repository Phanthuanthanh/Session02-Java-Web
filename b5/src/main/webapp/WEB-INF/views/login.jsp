<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head><title>Đăng nhập hệ thống</title></head>
<body style="display: flex; justify-content: center; align-items: center; height: 100vh; font-family: sans-serif;">
<div style="border: 1px solid #ccc; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
    <h2 style="text-align: center;">Đăng nhập Portal</h2>
    <c:if test="${not empty errorMessage}">
        <p style="color: red; text-align: center;">${errorMessage}</p>
    </c:if>
    <form action="<c:url value='/login'/>" method="post">
        <div style="margin-bottom: 10px;">
            Tài khoản: <br>
            <input type="text" name="username" required style="width: 100%; padding: 8px;">
        </div>
        <div style="margin-bottom: 20px;">
            Mật khẩu: <br>
            <input type="password" name="password" required style="width: 100%; padding: 8px;">
        </div>
        <button type="submit" style="width: 100%; padding: 10px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer;">
            Đăng nhập
        </button>
    </form>
</div>
</body>
</html>