create database if not exists Book_worm;

use Book_worm;

drop table if exists books;
drop table if exists customers;
drop table if exists authors;

create table authors(
    id int primary key auto_increment,
    full_name varchar(100) not null,
    birth_year int,
    nationality varchar(50)
);

create table books(
    id int primary key auto_increment,
    book_name varchar(255) not null,
    category varchar(50),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year int,
    foreign key(author_id) references authors(id) on delete set null
);

create table customers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(20) unique,
    registration_date datetime default current_timestamp
);
