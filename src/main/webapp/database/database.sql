/*
    step 1: open the oracle 10g cmd line interface
    set up the default connection as system/root
 */
SQL> connect system/root;

/* step 2: create the own database of your own project */

SQL> create user learning_management identified by learning_management;

/* now the grand the permission to the database */
SQL> grant dba to learning_management;

/* commit the sql query*/
SQL> commit;

/* creating a tables */

-->user_login table
-->enrol table
-->course_table
-->lessons table
-->marks
-->mentor_data
-->payment_table
-->work_progress

/* creating the user_login table*/
CREATE TABLE user_login (
   username  VARCHAR2(20) NOT NULL PRIMARY KEY,
   email     VARCHAR2(50) NOT NULL UNIQUE,
   password  VARCHAR2(50) NOT NULL,
   role      VARCHAR2(10) CHECK (role IN ('Student', 'Mentor', 'Admin')),
   status    VARCHAR2(10) CHECK (status IN ('active', 'inactive'))
);

CREATE TABLE course_table (
    coursename  VARCHAR2(25) NOT NULL PRIMARY KEY,
    description VARCHAR2(500) NOT NULL,
    mentorname  VARCHAR2(20) REFERENCES user_login(username),
    mentorimage VARCHAR2(100) NOT NULL,
    price       NUMBER(8,2) NOT NULL,
    thumbnail   VARCHAR2(500) NOT NULL
);

CREATE TABLE material_table (
    mentorname     VARCHAR2(20) REFERENCES user_login(username),
    coursename     VARCHAR2(25) REFERENCES course_table(coursename),
    material_title VARCHAR2(500) NOT NULL,
    material_desc  VARCHAR2(500) NOT NULL,
    material_link  VARCHAR2(500) NOT NULL
);

/*CREATING TABLE FOR COURSE_BOOKING*/
create table course_booking
(
    selected_course    varchar(25)   not null,
    mentorname         varchar(25)   references user_login(username),
    student_name       varchar(25)   references user_login(username),
    email              varchar(30)   references user_login(email),
    moible_number      number(10)    unique,
    payment            varchar(25)   check(payment in('cash','online','credit card'))
);


/* CREATING A TABLE FOR TASKS */
create table task_table
(
   coursename     varchar(25) REFERENCES course_table(coursename),
   mentorname     varchar(25)   references user_login(username),
   tasktitle      varchar(500)   not null,
   taskdesc       varchar(500)   not null,
   tasklink       varchar(500)   not null,
   enddate        date           not null
);