
CREATE TABLE "Students"
(
	 "Id"        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "FirstName" VARCHAR(50) NOT NULL,
    "LastName"  VARCHAR(50) NOT NULL,
    "BirthDate" DATE        NOT NULL,
    "IsActive"  BOOLEAN     NOT NULL DEFAULT TRUE
);

CREATE TABLE "Teachers"
(
	"Id"          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "FirstName"   VARCHAR(50)   NOT NULL,
    "LastName"    VARCHAR(50)   NOT NULL,
    "PhoneNumber" VARCHAR(13)   NOT NULL,
    "Salary"      NUMERIC(12,2) NOT NULL	
);

CREATE TABLE "Courses" (
    "Id"             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "Title"          VARCHAR(100)  NOT NULL,
    "DurationMonths" INTEGER       NOT NULL,
    "Price"          NUMERIC(12,2) NOT NULL,
    "TeacherId"      INTEGER       NOT NULL REFERENCES "Teachers" ("Id")
);

ALTER TABLE "Students" ADD COLUMN "Email" VARCHAR (100);
ALTER TABLE "Students" ADD COLUMN "Note" TEXT;

ALTER TABLE "Teachers" ALTER COLUMN "PhoneNumber" TYPE VARCHAR(20);

ALTER TABLE "Students" DROP COLUMN "Note";


INSERT INTO "Students" ("FirstName", "LastName", "BirthDate", "IsActive", "Email")
VALUES
    ('Dilshod', 'Qurbonshoyev', '2009-07-08', TRUE,  'kurbonsoevdilsod49@gmail.com'),
    ('Malika',  'Karimova',     '2004-11-02', TRUE,  'malika@example.com'),
    ('Sardor',  'Rahimov',      '2006-07-21', FALSE, 'sardor@example.com');
	
INSERT INTO "Teachers" ("FirstName", "LastName", "PhoneNumber", "Salary")
VALUES
    ('Nodirkhon', 'Abdimurotov', '+998901234567', 7000000.00),
    ('Dilnoza',   'Saidova',     '+998912345678', 6500000.00),
    ('Jasur',     'Ergashev',    '+998933456789', 8000000.00);
	
INSERT INTO "Courses" ("Title", "DurationMonths", "Price", "TeacherId")
VALUES
    ('PostgreSQL', 3, 500000.00, 1),
	('C# Enginering', 3, 500000.00, 2),
    ('Web dasturlash',      8, 700000.00, 3);

SELECT * FROM "Students";
SELECT * FROM "Teachers";
SELECT * FROM "Courses";

CREATE TABLE "PracticeTable" (
    "Id"   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "Name" VARCHAR(50)
);

DROP TABLE "PracticeTable";








