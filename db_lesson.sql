-- Q1
CREATE TABLE departments(
department_id INT unsigned auto_increment PRIMARY KEY,
name VARCHAR(20) NOT NULL,
created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT unsigned AFTER email; 

-- Q3
INSERT INTO departments(name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people(name,email,department_id)
VALUES
('Hidari','Hardboiled@gizumo.jp',1),
('Hino','ooo@gizumo.jp',1),
('kisaragi','Gentaro@gizumo.jp',1),
('Soma','Haruto@gizumo.jp',2),
('kazuraba','Kota@gizumo.jp',2),
('Tomari','Sinnosuke@gizumo.jp',2),
('Tenkuzi','Takeru@gizumo.jp',2),
('Hojo','Emu@gizumo.jp',3),
('Kiryu','Sento@gizumo.jp',4),
('Tokiwa','Sogo@gizumo.jp',5);

INSERT INTO reports (person_id, content)
VALUES
(1, '鈴木の日報3'),
(1, '鈴木の日報4'),
(1, '鈴木の日報5'),
(2, '田中の日報4'),
(2, '田中の日報5'),
(2, '田中の日報6'),
(4, '豊島の日報2'),
(4, '豊島の日報3'),
(4, '豊島の日報4'),
(4, '豊島の日報5');

-- Q4
UPDATE people SET department_id = 3 WHERE person_id = 1;

UPDATE people SET department_id = 4 WHERE person_id = 2;

UPDATE people SET department_id = 4 WHERE person_id = 3;

UPDATE people SET department_id = 5 WHERE person_id = 4;

UPDATE people SET department_id = 5 WHERE person_id = 5;

UPDATE people SET department_id = 2 WHERE person_id = 6;

-- Q5
SELECT * FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
-- peopleというテーブルから、department_idカラムが1であるすべてのレコードを対象としてcreated_atの昇順にname、email、ageの各列のデータを取り出します。

-- Q7
SELECT * FROM people WHERE 20 <= age AND age <= 29 AND gender = 2 OR 40 <= age AND age <= 49 AND gender = 1 ;

-- Q8
SELECT * FROM people WHERE department_id = 1  ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

-- Q10
SELECT p.name, d.name, r.content
FROM people p
JOIN departments d ON p.department_id = d.department_id
JOIN reports r ON p.person_id = r.person_id;

-- Q11
SELECT p.name FROM people p
LEFT JOIN reports r ON p.person_id = r.person_id
WHERE r.person_id IS NULL;