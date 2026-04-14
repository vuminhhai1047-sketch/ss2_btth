-- Nơi viết các câu lệnh SQL 
Create database cntt3_database;
DROP database cntt3_database;
USE cntt3_database;

DROP table student;


CREATE table class(
	class_id int ,
    class_name varchar(100) NOT NULL UNIQUE,
    primary key (class_id)
);

-- Các thao tác với bảng 
CREATE Table student(
	student_id int,
    student_name varchar(100) NOT NULL ,
    email varchar(100) NOT NULL UNIQUE,
    age tinyint check(age >= 17),
    gender tinyint default 0,
    class_id int NOT NULL,
    primary key(student_id),
    foreign key (class_id) references class(class_id)
);

DROP table borrow_books;
DROP table book;

CREATE table book(
	book_id char(5),
    book_name varchar(200) NOT NULL ,
    book_quantity int check(book_quantity >= 0 )  NOT NULL ,
    book_price decimal(10,2)  NOT NULL,
    primary key(book_id)
);

CREATE table borrow_books(
	borrow_books_id int auto_increment,
    day_borrow date default (current_date()),
    book_id char(5) NOT NULL,
    primary key(borrow_books_id),
    foreign key(book_id) references book(book_id)
);


alter table book
add column import_date date;


