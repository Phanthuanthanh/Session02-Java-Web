<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<div style="background: #f4f4f4; padding: 15px; border-bottom: 2px solid #ccc; font-family: Arial, sans-serif;">
    <strong>Mini Portal</strong> | Xin chào, <c:out value="${loggedUser}"/> (${role})
    <nav style="margin-top: 10px;">
        <a href="<c:url value='/employees'/>">Danh sách nhân viên</a> |
        <c:if test="${role == 'hr_manager'}">
            <a href="#">Quản lý lương</a> |
        </c:if>
        <a href="<c:url value='/logout'/>" style="color: red;">Đăng xuất</a>
    </nav>
</div>