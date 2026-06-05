--Q3.
CREATE TABLE Submissions (
 sub_id INT,
 parent_id INT
);
INSERT INTO Submissions (sub_id, parent_id) VALUES
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);

SELECT s.sub_id,
(
SELECT COUNT(DISTINCT b.sub_id)
from Submissions as b
where b.parent_id = s.sub_id
) as no_of_comments
FROM Submissions as s
where parent_id is null
group by s.sub_id;


--Q2.
CREATE TABLE user_actions
(
 user_id INT,
 event_id INT,
 event_type VARCHAR(20),
 event_date TIMESTAMP
);
INSERT INTO user_actions
VALUES
(445, 7765, 'sign-in', '2022-06-05 12:00:00'),
(742, 6458, 'sign-in', '2022-06-10 12:00:00'),
(648, 3124, 'like', '2022-06-18 12:00:00'),
(445, 3634, 'like', '2022-07-05 12:00:00'),
(742, 1374, 'comment', '2022-07-15 12:00:00'),
(999, 5555, 'sign-in', '2022-07-20 12:00:00');

SELECT 07 as mon,COUNT(*) as monthly_active_users
FROM user_actions as a
LEFT JOIN
user_actions as b
on
a.user_id = b.user_id 
where EXTRACT(MONTH FROM a.event_date) = 07
and EXTRACT(MONTH FROM b.event_date) = 06;


--Q1.
CREATE TABLE transactions
(
 transaction_id INT PRIMARY KEY,
 merchant_id INT,
 credit_card_id INT,
 amount INT,
 transaction_timestamp TIMESTAMP
);
INSERT INTO transactions
VALUES
(1, 101, 1, 100, '2022-09-25 12:00:00'),
(2, 101, 1, 100, '2022-09-25 12:08:00'),
(3, 101, 1, 100, '2022-09-25 12:28:00'),
(4, 102, 2, 300, '2022-09-25 12:00:00'),
(6, 102, 2, 400, '2022-09-25 14:00:00');

SELECT count(*) 
FROM transactions as t
LEFT JOIN
transactions as t2
on
t.merchant_id = t2.merchant_id
where
t.credit_card_id = t2.credit_card_id
and 
EXTRACT(MINUTE FROM t.transaction_timestamp)-EXTRACT(MINUTE FROM t2.transaction_timestamp)<=10 
group by t.transaction_id