# Verification with SystemVerilog

[Teaching](../../) · [RTL và kiểm chứng](../) · [Sách và ví dụ coverage](../../03-systemverilog/)

## Kiểm chứng bằng SystemVerilog

Kết nối testbench với DUT, tổ chức giao dịch bằng lớp, task và function. Sinh dữ liệu ngẫu nhiên, dùng coverage để tìm trường hợp còn thiếu và assertion để phát hiện vi phạm. Khóa còn giới thiệu DPI và giao tiếp giữa các tiến trình.

**Mục tiêu** — Phân biệt điều kiện đã được kích hoạt với hành vi đã được kiểm tra đúng.

| Thông tin | Chi tiết |
|---|---|
| Mã khóa | LANG-SVVER |
| Thời lượng | 2 ngày |
| Nội dung theo đề cương | 10 bài giảng và 6 bài lab |
| Kiến thức đầu vào | RTL Verilog, thiết kế bằng SystemVerilog và logic số |
| Công cụ trong tài liệu | Vivado 2023.1 |

## Bài tập đề xuất

Dùng ChipLab chạy hai chuỗi 0→1→2 và 0→2→1. Chỉ ra vì sao đã gặp đủ ba trạng thái nhưng vẫn thiếu một số chuyển trạng thái.

---

Nguồn biên soạn — [LANG-SVVER · Course Specification](https://drive.google.com/file/d/14xaYS5oRm92XfxFnd2IaDW-slUi-PAhH/view?usp=drivesdk), November 2023. Bài tập trên là gợi ý bổ sung cho lớp học.
