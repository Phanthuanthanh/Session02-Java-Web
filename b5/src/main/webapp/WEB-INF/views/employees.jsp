<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Danh sách nhân viên</title>
    <style>
        table { width: 100%; border-collapse: collapse; margin-top: 20px; font-family: Arial, sans-serif; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f8f9fa; }
        .badge { padding: 5px 10px; border-radius: 4px; color: white; font-size: 12px; font-weight: bold; }
    </style>
</head>
<body>
<%@ include file="common/header.jsp" %>

<div style="padding: 20px;">
    <h2>Danh sách nhân viên chuyên nghiệp</h2>
    <table>
        <thead>
        <tr>
            <th>STT</th>
            <th>Mã NV</th>
            <th>Họ tên</th>
            <th>Phòng ban</th>
            <th>Lương</th>
            <th>Ngày vào làm</th>
            <th>Trạng thái</th>
            <th>Thao tác</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="emp" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td><c:out value="${emp.code}"/></td>
                <td><c:out value="${emp.name}"/></td>
                <td><c:out value="${emp.department}"/></td>
                <td><fmt:formatNumber value="${emp.salary}" pattern="#,### VNĐ"/></td>
                <td><fmt:formatDate value="${emp.joinDate}" pattern="dd/MM/yyyy"/></td>
                <td>
                    <c:choose>
                        <c:when test="${emp.status == 'Đang làm'}">
                            <span class="badge" style="background-color: #28a745;">Đang làm</span>
                        </c:when>
                        <c:when test="${emp.status == 'Nghỉ phép'}">
                            <span class="badge" style="background-color: #fd7e14;">Nghỉ phép</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge" style="background-color: #007bff;">Thử việc</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a href="<c:url value='/employees/${emp.code}'/>">Xem chi tiết</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <p style="margin-top: 20px;">
        <strong>Tổng lương phòng Kỹ thuật: </strong>
        <span style="color: blue;"><fmt:formatNumber value="${techTotal}" pattern="#,### VNĐ"/></span>
    </p>
</div>

<%@ include file="common/footer.jsp" %>
</body>
</html>