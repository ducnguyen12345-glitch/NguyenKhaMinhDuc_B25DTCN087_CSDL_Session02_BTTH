drop database quanlybook;
create database quanlybook;
use quanlybook;

drop table book;
create table BOOK(
	book_id char(5) primary key,
    name_book varchar(200) not null,
    quantity_book int check(quantity_book >= 0),
    price decimal(10,2) default 5000
);

alter table BOOK
add column NGAYNHAP date;

drop table BORROW_BOOKS;
create table BORROW_BOOKS(
	borrow_id int auto_increment primary key,
    book_id char(5),
    borrow_date date default (current_date),
    foreign key(book_id) references BOOK(book_id)
);