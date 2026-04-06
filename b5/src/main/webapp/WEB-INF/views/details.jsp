<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head><title>Chi tiết nhân viên</title></head>
<body>
<%@ include file="common/header.jsp" %>
<div style="padding: 20px;">
        <h2>Thông tin chi tiết: <c:out value="${emp.name}"/></h2>
        <ul>
                <li><strong>Mã nhân viên:</strong> ${emp.code}</li>
                <li><strong>Phòng ban:</strong> ${emp.department}</li>
                <li><strong>Ngày vào làm:</strong> <fmt:formatDate value="${emp.joinDate}" pattern="dd/MM/yyyy"/></li>
                <li><strong>Trạng thái:</strong> ${emp.status}</li>
                <li><strong>Mức lương:</strong>
                        <c:choose>
                                <c:when test="${role == 'hr_manager'}">
                                        <fmt:formatNumber value="${emp.salary}" pattern="#,### đ"/>
                                </c:when>
                                <c:otherwise>
                                        <span style="color: gray;">*** (Chỉ Quản lý mới được xem)</span>
                                </c:otherwise>
                        </c:choose>
                </li>
        </ul>
        <br>
        <a href="<c:url value='/employees'/>">&larr; Quay lại danh sách</a>
</div>
<%@ include file="common/footer.jsp" %>
</body>
</html>