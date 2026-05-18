use rikkeiClinicDB;
-- Vi phạm tính nguyên tử atocimity của ACID vì chuyển giường bênhj phải thực hiện 
-- trọn vẹn xóa cũ phải thay mới, nhưng trong đoạn chỉ mới xóa mà chưa được gán lại
-- giường mới khiến bệnh nhân rơi vào trọng thái lơ lửng.

drop procedure TransferBed;

delimiter //
create procedure TransferBed (in p_patient_id int, in p_new_bed_id int)
begin
	declare exit handler for sqlexception
    begin 	
		rollback;
	end;
    
    start transaction;
	update beds set patient_id = null where patient_id = p_patient_id;
    update beds set patient_id = p_patient_id where bed_id = p_new_bed_id; 
    commit ;

end //
delimiter ;


