DROP DATABASE hobbies_managent;
CREATE DATABASE hobbies_managent;

USE hobbies_managent;

CREATE TABLE person(
	id int primary key,
    lastName varchar(255) not null,
    firstName varchar(255) not null,
    email varchar(100) unique,
    adress varchar(255),
    city varchar(255)
);

CREATE TABLE hobbies(
	id int primary key,
    name varchar(100) check(length(name) > 4),
    personId int,
    foreign key(personId) references person(id)
);