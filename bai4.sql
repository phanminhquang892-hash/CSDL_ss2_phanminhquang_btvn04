/*
Giải pháp 1: sửa trực tiếp
- MySQL sẽ tự động chuyển đổi kiểu dữ liệu từ int sang varchar
- Thực hiện trong một lệnh duy nhất
- Đơn giản nhưng có thể gây ảnh hưởng tới dữ liệu
Giải pháp 2: Thêm cột mới
- Đỡ ảnh hưởng tới bảng và dữ liệu khác
- Nhưng lâu hơn và độ hiệu quả cao hơn

Tiêu chí		 |	Giải pháp 1		|	Giải pháp 2
Độ đơn giản		 |	 Dễ	 			|	Hơi dài
An toàn			 |	 Thấp hơn	 	|	Cao hơn
Phù hợp bảng lớn |	 Không tốt	 	|	Tốt

 vì vậy em chọn phương án 2 để đỡ sảy ra lỗi hơn

*/
create database bai4 ;
use bai4;

create table USERS(
	Phone int primary key 
);

alter table USERS
add Phone_new varchar(15);

drop database bai4;