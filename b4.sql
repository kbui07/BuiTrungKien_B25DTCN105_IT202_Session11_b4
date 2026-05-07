-- đầu vào
-- p_patient_id -> mã bệnh nhân
-- p_phone -> số điện thoại
-- đầu ra 
-- p_total_debt -> tổng nợ của bệnh nhân
-- p_message -> thông báo trạng thái

create database clinic_system;
use clinic_system;

create table patients (
    patient_id int primary key,
    full_name varchar(100),
    phone varchar(20),
    total_debt decimal(10,2)
);

insert into patients values
(1, 'nguyen van a', '0901111111', 500000),
(2, 'tran thi b', '0902222222', 1200000),
(3, 'le van c', '0903333333', 0);

delimiter //

create procedure getpatientdebt(
    in p_patient_id int,
    in p_phone varchar(20),
    out p_total_debt decimal(10,2),
    out p_message varchar(100)
)
begin
    if p_patient_id is null and p_phone is null then
        set p_total_debt = 0;
        set p_message = 'loi: vui long nhap id hoac so dien thoai';
    else
        -- tìm theo id
        if p_patient_id is not null then
            select total_debt
            into p_total_debt
            from patients
            where patient_id = p_patient_id;
        -- tìm theo phone
        else
            select total_debt
            into p_total_debt
            from patients
            where phone = p_phone;
        end if;
        -- không tìm thấy
        if p_total_debt is null then
            set p_total_debt = 0;
            set p_message = 'khong tim thay benh nhan';
        else
            set p_message = 'tra cuu thanh cong';
        end if;
    end if;
end //

delimiter ;

call getpatientdebt(
    1,
    null,
    @debt,
    @msg
);
select @debt, @msg;

call getpatientdebt(
    null,
    '0902222222',
    @debt,
    @msg
);
select @debt, @msg;

call getpatientdebt(
    null,
    null,
    @debt,
    @msg
);
select @debt, @msg;

call getpatientdebt(
    999,
    null,
    @debt,
    @msg
);
select @debt, @msg;