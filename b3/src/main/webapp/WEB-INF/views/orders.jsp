<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Danh sách đơn hàng</title>
    <style>
        table { width: 80%; border-collapse: collapse; margin: 20px auto; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background-color: #eee; }
    </style>
</head>
<body>
<div style="width: 80%; margin: auto;">
    <h2>Xin chào, ${loggedUser}! Vai trò: ${role}</h2>
    <a href="<c:url value='/logout'/>">Đăng xuất</a>

    <h3>Danh sách đơn hàng</h3>
    <table>
        <tr>
            <th>Mã đơn</th>
            <th>Sản phẩm</th>
            <th>Tổng tiền</th>
            <th>Ngày đặt</th>
        </tr>
        <c:forEach items="${orderList}" var="o">
            <tr>
                <td>${o.id}</td>
                <td>${o.productName}</td>
                <td><fmt:formatNumber value="${o.price}" type="currency" currencySymbol="VNĐ"/></td>
                <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy"/></td>
            </tr>
        </c:forEach>
    </table>

    <p><strong>Tổng lượt xem hệ thống: ${applicationScope.totalViewCount}</strong></p>
</div>
</body>
</html>