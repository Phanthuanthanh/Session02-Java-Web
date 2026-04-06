<%--
  PHẦN 1: BẢNG PHÂN TÍCH 5 VẤN ĐỀ TRONG TRANG JSP CŨ
  1. <%! private int requestCounter = 0; %> -> Race Condition: Biến dùng chung gây sai số khi nhiều người truy cập.
  2. -> HTML Comment: Lộ thông tin nội bộ khi người dùng "View Source".
  3. <%= sv.getScore()%>; -> Syntax Error: Dư dấu chấm phẩy (;) trong Expression gây lỗi biên dịch.
  4. Logic xếp loại if-else -> Fat View: Logic nghiệp vụ nằm ở View vi phạm nguyên tắc thiết kế "Thin View".
  5. <%= sv.getFullName() %> -> XSS Vulnerability: Không an toàn, dễ bị chèn mã độc JavaScript.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Báo cáo điểm sinh viên</title>
    <style>
        table { width: 80%; border-collapse: collapse; margin: 20px auto; font-family: Arial; }
        th, td { border: 1px solid #ccc; padding: 12px; text-align: left; }
        th { background-color: #f2f2f2; }
        .rank-bad { color: red; font-weight: bold; }
    </style>
</head>
<body>
<div style="width: 80%; margin: auto;">
    <h1><c:out value="${reportTitle}" /></h1>

    <table>
        <thead>
        <tr>
            <th>STT</th>
            <th>Họ tên</th>
            <th>Điểm</th>
            <th>Xếp loại</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${studentList}" var="sv" varStatus="status">
            <tr>
                <td>${status.count}</td>
                <td><c:out value="${sv.fullName}" /></td>
                <td>${sv.score}</td>
                <td>
                    <c:choose>
                        <c:when test="${sv.score >= 90}">Xuất sắc</c:when>
                        <c:when test="${sv.score >= 80}">Giỏi</c:when>
                        <c:when test="${sv.score >= 70}">Khá</c:when>
                        <c:when test="${sv.score >= 60}">Trung bình khá</c:when>
                        <c:when test="${sv.score >= 50}">Trung bình</c:when>
                        <c:otherwise><span class="rank-bad">Yếu</span></c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>