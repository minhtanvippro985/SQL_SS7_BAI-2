CREATE DATABASE TrainingManagement;
USE TrainingManagement;

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    payment_date DATE NOT NULL
);

INSERT INTO Payments (student_id, amount, payment_date) VALUES
(101, 5000000, '2023-01-10'),
(101, 7000000, '2023-02-15'),
(102, 15000000, '2023-03-01'),
(103, 4000000, '2023-03-10'),
(103, 4000000, '2023-04-20');


SELECT summary.student_Id , summary.total_spent 
FROM(
	SELECT c.student_id , sum(c.amount) as total_spent
    FROM Payments c
    GROUP BY c.student_id
    HAVING SUM(amount) > 1000000
) AS summary

-- khi dùng subquery , phải dùng bí danh 
-- ban dùng sum bên trong 
