<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Trang Chào Mừng</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .container { border: 1px solid #ddd; padding: 20px; border-radius: 8px; width: 300px; }
        h2 { color: #2c3e50; }
    </style>
</head>
<body>
<div class="container">
    <h2>Xin chào!</h2>
    <p>Nhân viên: <strong>${staffName}</strong></p>
    <p>Bộ phận: <strong>${department}</strong></p>
</div>
</body>
</html>
<%--
  1. Lỗi MyWebAppInitializer: "/api/*" khiến /welcome bị 404 vì DispatcherServlet chỉ nhận
     các request bắt đầu bằng /api/. Các URL khác (như /welcome) sẽ bị Tomcat bỏ qua.
     DispatcherServlet lúc này chỉ đang nghe các URL như: /api/test, /api/user...

  2. Lỗi WebConfig: ComponentScan quét sai gói "service" khiến Spring không tìm thấy @Controller.
     Spring tìm @Controller ở "com.demo.service" (không có) và bỏ qua gói "com.demo.controller"

  3. Tổng hợp: Nếu chỉ sửa lỗi 1 mà không sửa lỗi 2, ứng dụng KHÔNG chạy. Vì dù Servlet
     đã nhận được Request nhưng bên trong lại không có Controller nào được khởi tạo để xử lý
--%>