<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>Tìm kiếm sự kiện</title>
    <style>
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f2f2f2; }
        .badge-free { background: #28a745; color: white; padding: 3px 8px; border-radius: 4px; font-size: 12px; }
        .status-soldout { color: #dc3545; font-weight: bold; }
        .status-warning { color: #ff8c00; font-weight: bold; }
    </style>
</head>
<body>
<h2>Kết quả tìm kiếm cho: <c:out value="${keyword}" /></h2>

<p>Tìm thấy <strong>${totalFound}</strong> sự kiện. (Độ dài từ khóa: ${fn:length(keyword)} ký tự)</p>

<c:if test="${not empty message}">
    <p style="color: blue; font-style: italic;">${message}</p>
</c:if>

<c:choose>
    <c:when test="${empty events}">
        <p>Không tìm thấy sự kiện nào phù hợp.</p>
    </c:when>
    <c:otherwise>
        <table>
            <thead>
            <tr>
                <th>STT</th>
                <th>Tên sự kiện</th>
                <th>Ngày tổ chức</th>
                <th>Giá vé</th>
                <th>Vé còn lại</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${events}" var="e" varStatus="st">
                <tr>
                    <td>${st.count}</td>
                    <td><c:out value="${e.name}" /></td>
                    <td>${e.eventDate}</td>
                    <td>
                        <c:choose>
                            <c:when test="${e.price == 0}"><span class="badge-free">MIỄN PHÍ</span></c:when>
                            <c:otherwise><fmt:formatNumber value="${e.price}" pattern="#,###"/> đ</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${e.remainingTickets == 0}"><span class="status-soldout">HẾT VÉ</span></c:when>
                            <c:when test="${e.remainingTickets < 10}"><span class="status-warning">Sắp hết (${e.remainingTickets})</span></c:when>
                            <c:otherwise>${e.remainingTickets}</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:url value="/events/${e.id}/book" var="url" />
                        <a href="${url}" ${e.remainingTickets == 0 ? 'style="color:gray; pointer-events:none;"' : ''}>Đặt vé</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

<hr>
<c:if test="${not empty events}">
    <p>Sự kiện đầu tiên: <strong>${fn:toUpperCase(events[0].name)}</strong></p>
</c:if>
</body>
</html>