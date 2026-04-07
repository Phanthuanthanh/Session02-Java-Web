1) XSS là gì? Vì sao `<c:out value="${keyword}"/>` an toàn hơn `${keyword}`?

XSS (Cross-Site Scripting) là lỗi bảo mật khi kẻ tấn công chèn mã HTML/JavaScript độc hại vào trang web để trình duyệt của người dùng thực thi.
Trong trường hợp này, `<c:out value="${keyword}"/>` an toàn hơn `${keyword}` vì `c:out` sẽ **escape** các ký tự đặc biệt như `<`, `>`, `"`, `&`, nên trình duyệt chỉ hiển thị dưới dạng chữ thường. Còn `${keyword}` in trực tiếp ra HTML, nên nếu input là `<script>alert(1)</script>` thì script có thể chạy.

2) `<c:if>` khác gì `<c:choose>/<c:when>/<c:otherwise>`? Nên dùng loại nào cho “Giá vé” và “Vé còn lại”?
`<c:if>` chỉ kiểm tra **một điều kiện**. Nếu điều kiện đúng thì hiển thị nội dung, còn sai thì bỏ qua.
`<c:choose>` giống `if - else if - else`: dùng khi có **nhiều nhánh loại trừ nhau**, chỉ một nhánh được chạy.
Trong bài này, phần **“Giá vé”** và **“Vé còn lại”** nên dùng `<c:choose>` vì mỗi cột có nhiều trạng thái khác nhau: miễn phí / có giá, hết vé / sắp hết / còn nhiều vé. Dùng `<c:choose>` sẽ rõ ràng hơn `<c:if>`.

3) `<c:url>` giải quyết vấn đề gì so với hardcode `href="/events/1/book"`?
`<c:url>` tự thêm **context path** của ứng dụng, nên link vẫn đúng khi deploy ở nhiều môi trường khác nhau.
Nếu hardcode `href="/events/1/book"`, link sẽ luôn trỏ từ root của server. Khi ứng dụng được deploy với context path `/ticketing` thay vì `/`, URL đúng phải là `/ticketing/events/1/book`.
Vì vậy, `<c:url>` giúp tránh lỗi link hỏng khi đổi tên ứng dụng hoặc đổi đường dẫn deploy.

