create database edu_pro;
use edu_pro;

create table sinhvien (
    masv varchar(10) primary key,
    tensv varchar(100),
    ngaysinh date
);

create table khoahoc (
    makh varchar(10) primary key,
    tenkh varchar(100)
);

create table dangky (
    masv varchar(10),
    makh varchar(10),
    diem float,
    primary key (masv, makh),
    foreign key (masv) references sinhvien(masv),
    foreign key (makh) references khoahoc(makh)
);

insert into sinhvien values
('sv001','an','2000-01-01'),
('sv002','binh','2002-05-10'),
('sv003','chi','2003-07-20'),
('sv004','dung','1999-12-12'),
('sv005','em','2004-03-15');

insert into khoahoc values
('kh01','tieng anh giao tiep'),
('kh02','triet hoc'),
('kh03','lap trinh sql');

insert into dangky values
('sv001','kh01',8.5),
('sv002','kh01',9.5),
('sv003','kh01',9.5),
('sv001','kh02',7.0),
('sv002','kh03',8.0);

select *
from sinhvien
where ngaysinh > (
    select ngaysinh
    from sinhvien
    where masv = 'sv001'
);

select sv.tensv, sv.masv, dk.diem
from sinhvien sv
join dangky dk on sv.masv = dk.masv
join khoahoc kh on dk.makh = kh.makh
where kh.tenkh = 'tieng anh giao tiep'
and dk.diem = (
    select max(dk2.diem)
    from dangky dk2
    join khoahoc kh2 on dk2.makh = kh2.makh
    where kh2.tenkh = 'tieng anh giao tiep'
);

select *
from sinhvien
where masv not in (
    select masv from dangky
);

delete from dangky
where makh = (
    select makh from khoahoc where tenkh = 'triet hoc'
);

delete from khoahoc
where tenkh = 'triet hoc';