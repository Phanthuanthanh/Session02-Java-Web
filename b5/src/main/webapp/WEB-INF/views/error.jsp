<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head><title>Lỗi hệ thống</title></head>
<body style="text-align: center; padding-top: 50px; font-family: sans-serif;">
<h1 style="color: #dc3545;">Rất tiếc!</h1>
<div style="background: #fff3f3; border: 1px solid #fabebe; display: inline-block; padding: 20px; border-radius: 8px;">
    <p style="font-size: 18px;">${errorMessage}</p>
    <a href="<c:url value='/employees'/>">Quay lại trang chủ</a>
</div>
</body>
</html>