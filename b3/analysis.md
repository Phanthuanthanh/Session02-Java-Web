1) Tại sao thông báo lỗi đăng nhập nên lưu ở Request Scope?

Thông báo lỗi đăng nhập chỉ có ý nghĩa ngay sau lần gửi form bị sai. Đây là dữ liệu ngắn hạn, dùng để hiển thị một lần rồi hết, nên phù hợp với Request Scope.
Nếu lưu nhầm vào Session Scope thì lỗi dễ bị "dính" qua các request sau. Người dùng có thể đã đăng nhập đúng hoặc đã chuyển trang khác nhưng vẫn thấy thông báo cũ, gây hiểu nhầm và trải nghiệm không tốt. Ngoài ra, session cũng bị giữ thêm dữ liệu không cần thiết nếu không xóa kịp thời.
Kết luận: lỗi đăng nhập là thông điệp tạm thời theo từng request, vì vậy nên để ở Request Scope.

2) Tại sao `totalViewCount` phải lưu ở Application Scope?

`totalViewCount` là bộ đếm toàn hệ thống, phản ánh tổng số lượt xem trang đơn hàng của tất cả người dùng. Vì là dữ liệu dùng chung, nó phải nằm ở Application Scope để mọi phiên đăng nhập đều nhìn cùng một con số.
Nếu lưu vào Session Scope thì mỗi nhân viên có một bộ đếm riêng. Ví dụ nhân viên A thấy 3, nhân viên B thấy 1, quản lý C thấy 5. Khi đó, số liệu không còn là "tổng lượt xem hệ thống" nữa mà chỉ là "lượt xem trong phiên của từng người".
Kết luận: chỉ số mang tính toàn cục đặt ở Application Scope; chỉ số cá nhân mới đặt ở Session Scope.

3) Race Condition là gì và vì sao đoạn tăng đếm có nguy cơ?

Race condition là tình trạng nhiều request cùng truy cập và cập nhật một dữ liệu chung tại cùng thời điểm, làm kết quả phụ thuộc vào thứ tự chạy và có thể sai lệch.
Đoạn tăng đếm bạn đưa ra có dạng đọc giá trị hiện tại, tăng lên 1, rồi ghi lại. Ba bước này không phải một thao tác nguyên tử. Nếu hai request cùng đọc một giá trị cũ rồi cùng ghi lại, một lần tăng có thể bị mất. Vì vậy tổng đếm thực tế có thể thấp hơn số lượt truy cập thật.

4) Đề xuất cách phòng tránh

- Cách đơn giản: đồng bộ hóa khi cập nhật bộ đếm để chỉ một request được sửa tại một thời điểm.
- Cách tốt hơn cho bộ đếm: dùng kiểu dữ liệu nguyên tử để phép tăng là an toàn trong môi trường đa luồng.

Kết luận: với dữ liệu dùng chung toàn ứng dụng, luôn cần cơ chế cập nhật thread-safe để tránh mất dữ liệu khi nhiều người dùng truy cập đồng thời.



