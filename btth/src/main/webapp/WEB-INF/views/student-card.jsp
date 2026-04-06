<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Thẻ Sinh Viên Điện Tử</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .card { border: 2px solid #000; width: 350px; padding: 15px; border-radius: 8px; margin-top: 20px; background-color: #f9f9f9; }
        .error { color: red; margin-top: 10px; font-weight: bold; }
        .rank-gioi { color: green; }
        .rank-kha { color: blue; }
        .rank-tb { color: orange; }
        .rank-canhbao { color: red; font-weight: bold; }
    </style>
</head>
<body>
<h2>Tra cứu Thẻ sinh viên điện tử</h2>
<form action="<c:url value='/student-card'/>" method="get">
    Mã sinh viên: <input type="text" name="msv" value="${param.msv}" placeholder="Ví dụ: SV001">
    <button type="submit">Xem thẻ</button>
</form>

<c:if test="${not empty errorMessage}">
    <div class="error">${errorMessage}</div>
</c:if>

<c:if test="${not empty studentName}">
    <div class="card">
        <h3 style="text-align: center; border-bottom: 1px solid #ccc; padding-bottom: 10px;">THẺ SINH VIÊN</h3>
        <p><strong>Mã SV:</strong> ${studentId}</p>
        <p><strong>Họ và tên:</strong> <c:out value="${studentName}"/></p>
        <p><strong>Khoa:</strong> <c:out value="${faculty}"/></p>
        <p><strong>Năm học:</strong> ${year}</p>
        <p><strong>GPA:</strong> ${gpa}</p>
        <p><strong>Xếp loại:</strong>
            <c:choose>
                <c:when test="${gpa >= 8.0}"><span class="rank-gioi">Giỏi</span></c:when>
                <c:when test="${gpa >= 6.5}"><span class="rank-kha">Khá</span></c:when>
                <c:when test="${gpa >= 5.0}"><span class="rank-tb">Trung bình</span></c:when>
                <c:otherwise><span class="rank-canhbao">Cảnh báo học vụ</span></c:otherwise>
            </c:choose>
        </p>
    </div>
</c:if>

<p style="margin-top: 20px;">
    <a href="<c:url value='/student-card'/>">Tra cứu sinh viên khác</a>
</p>
</body>
</html>