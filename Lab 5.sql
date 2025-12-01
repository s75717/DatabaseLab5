CREATE DATABASE fleetManagement;
USE fleetManagement;

-- ==========================
--  CREATE TABLES
-- ==========================

CREATE TABLE branch(
    brchNo INT PRIMARY KEY,
    brchName VARCHAR(50) NOT NULL,
    ofcNo VARCHAR(20),
    ctcPerson VARCHAR(20)
);

CREATE TABLE driver(
    drvNo INT PRIMARY KEY,
    drvName VARCHAR(20) NOT NULL,
    joinDate DATE,
    brchNo INT,
    FOREIGN KEY (brchNo) REFERENCES branch(brchNo) ON UPDATE CASCADE
);

CREATE TABLE vehicle(
    vhclNo INT PRIMARY KEY AUTO_INCREMENT,
    platNum VARCHAR(20) NOT NULL,
    model VARCHAR(50),
    year INT,
    lastFleetMain DATE
) AUTO_INCREMENT=200001;

CREATE TABLE fleet(
    fleetNo INT PRIMARY KEY AUTO_INCREMENT,
    drvNo INT,
    vhclNo INT,
    fleetDate DATE,
    fleetType CHAR(2) CHECK (fleetType IN ('01','02')),
    fleetStat VARCHAR(20),
    FOREIGN KEY (drvNo) REFERENCES driver(drvNo),
    FOREIGN KEY (vhclNo) REFERENCES vehicle(vhclNo) ON UPDATE CASCADE
) AUTO_INCREMENT=9000001;

CREATE TABLE job(
    jobID VARCHAR(20) PRIMARY KEY,
    descrip VARCHAR(50),
    srvCharge DECIMAL(7,2),
    partChange DECIMAL(7,2),
    unit VARCHAR(10)
);

CREATE TABLE fleetDetails(
    fleetNo INT,
    jobID VARCHAR(20),
    qty INT,
    chargeAmount DECIMAL(7,2),
    FOREIGN KEY (fleetNo) REFERENCES fleet(fleetNo),
    FOREIGN KEY (jobID) REFERENCES job(jobID) ON UPDATE CASCADE
);

CREATE TABLE billing(
    billNo INT PRIMARY KEY AUTO_INCREMENT,
    fleetNo INT,
    pymtType VARCHAR(20),
    pymtDate DATE,
    pymtAmount DECIMAL(7,2),
    FOREIGN KEY (fleetNo) REFERENCES fleet(fleetNo) ON UPDATE CASCADE
) AUTO_INCREMENT=88000001;

-- 1. Insert into branch FIRST (driver depends on branch)
INSERT INTO branch (brchNo, brchName, ofcNo, ctcPerson) VALUES
(10, 'Kuala Terengganu', '09-6671020', 'Amri Aziz'),
(11, 'Kemaman', '09-6951234', 'Sharifah Syed Ali'),
(12, 'Besut', '09-6973490', 'Rohaiza Rahmad');

-- 2. Insert into driver
INSERT INTO driver (drvNo, drvName, joinDate, brchNo) VALUES
(1001, 'Mohd Hashim Ali', '2015-09-12', 10),
(1002, 'Hamzah Razali', '2015-10-14', 11),
(1003, 'Arif Fadillah', '2015-10-15', 12),
(1004, 'Wan Haizan Wan Omar', '2015-11-02', 10),
(1005, 'Badrulhisham Mokhtar', '2016-01-15', 11);

-- 3. Insert vehicles
INSERT INTO vehicle (vhclNo, platNum, model, year, lastFleetMain) VALUES
(200001, 'TBS1234', 'MAN SE', 2015, '2016-01-17'),
(200002, 'TBS2021', 'MAN SE', 2015, '2016-01-04'),
(200003, 'TBU5912', 'Hino Motors', 2015, '2016-01-15'),
(200004, 'TBU9890', 'Nissan Motors', 2015, '2016-01-15'),
(200005, 'TBV2000', 'Hino Motors', 2016, '2016-02-26'),
(200006, 'TBW7878', 'Hino Motors', 2016, '2015-12-02');

-- 4. Insert fleet
INSERT INTO fleet (fleetNo, drvNo, vhclNo, fleetDate, fleetType, fleetStat) VALUES
(9000001, 1001, 200001, '2015-10-10', '01', 'Closed'),
(9000002, 1002, 200002, '2015-11-05', '01', 'Closed'),
(9000003, 1004, 200003, '2015-11-17', '01', 'Closed'),
(9000004, 1001, 200001, '2015-11-21', '02', 'WIP'),
(9000005, 1003, 200004, '2015-11-25', '01', 'Closed'),
(9000006, 1005, 200005, '2015-12-14', '01', 'Closed'),
(9000007, 1001, 200006, '2015-12-16', '01', 'Closed'),
(9000008, 1004, 200002, '2016-01-04', '01', 'Closed'),
(9000009, 1005, 200003, '2016-01-15', '01', 'WIP'),
(9000010, 1003, 200004, '2016-01-15', '02', 'WIP'),
(9000011, 1001, 200001, '2016-01-17', '01', 'Open'),
(9000012, 1002, 200005, '2016-02-26', '01', 'Open');

-- 5. Insert job
INSERT INTO job VALUES
('Lub-01', 'Lubricant Minor Svs', 100.00, 500.00, '1 unit'),
('Lub-02', 'Lubricant Major Svs', 200.00, 800.00, '1 unit'),
('Lub-03', 'Lubricant Major Svs + Break Lubricant', 500.00, 1200.00, '1 unit'),
('Part-01', 'Spare Part Service Minor', 300.00, 600.00, '1 unit'),
('Part-02', 'Spare Part Service Major', 300.00, 1400.00, '1 unit'),
('Part-03', 'Spare Part Service Overhaul', 1200.00, 8000.00, '1 unit'),
('AirC-01', 'Air-Cond Minor Maintenance', 400.00, 600.00, '1 unit'),
('AirC-02', 'Air-Cond Major Maintenance', 700.00, 1500.00, '1 unit'),
('AirC-03', 'Air-Cond Replacement', 600.00, 6000.00, '1 unit'),
('BA-01', 'Balancing & Alignment', 300.00, 100.00, '1 unit'),
('Tyre-01', 'Rotation', 150.00, 0.00, 'N.A'),
('Tyre-02', 'Tyres Replacement', 60.00, 1000.00, '1 unit'),
('WTY-01', 'Warranty Minor', 0.00, 0.00, '1 unit'),
('WTY-02', 'Warranty Major', 0.00, 0.00, '1 unit');

-- 6. Insert fleet details
INSERT INTO fleetDetails VALUES
(9000001, 'Lub-01', 1, 600.00),
(9000001, 'Part-01', 1, 1000.00),
(9000002, 'Lub-01', 1, 900.00),
(9000002, 'Part-01', 1, 6600.00),
(9000002, 'AirC-01', 1, 2200.00),
(9000003, 'Lub-02', 1, 9200.00),
(9000003, 'Part-02', 1, 400.00),
(9000003, 'BA-01', 1, 600.00),
(9000004, 'AirC-03', 1, 1700.00),
(9000005, 'Lub-03', 1, 900.00),
(9000006, 'Lub-01', 1, 600.00),
(9000006, 'Part-01', 1, 1000.00),
(9000007, 'Lub-02', 1, 2200.00),
(9000007, 'Part-02', 1, 1200.00),
(9000007, 'Tyre-02', 1, 6600.00),
(9000008, 'Lub-01', 1, 900.00),
(9000008, 'Part-01', 1, 1000.00),
(9000009, 'Lub-03', 1, 900.00),
(9000009, 'Part-02', 1, 0.00),
(9000009, 'AirC-02', 1, 1700.00),
(9000009, 'Tyre-01', 1, 6600.00),
(9000010, 'AirC-03', 1, 400.00),
(9000010, 'Part-02', 1, 1700.00),
(9000011, 'Lub-02', 1, 1700.00),
(9000011, 'Part-01', 1, 6600.00),
(9000011, 'AirC-01', 1, 400.00),
(9000012, 'Lub-03', 1, 1700.00),
(9000012, 'Part-02', 1, 400.00),
(9000012, 'BA-01', 1, 1700.00);

-- 7. Insert billing
INSERT INTO billing (billNo, fleetNo, pymtType, pymtDate, pymtAmount) VALUES
(88000001, 9000001, 'Credit', '2015-10-10', 1500.00),
(88000002, 9000002, 'Credit', '2015-11-05', 2500.00),
(88000003, 9000003, 'Credit', '2015-11-17', 4800.00),
(88000004, 9000004, 'Wty Credit', '2015-11-21', 0.00),
(88000005, 9000005, 'Credit', '2015-11-25', 1700.00),
(88000006, 9000006, 'Credit', '2015-12-14', 1500.00),
(88000007, 9000007, 'Cash', '2015-12-02', 6520.00),
(88000008, 9000008, 'Credit', '2016-01-04', 1500.00),
(88000009, 9000009, 'Credit', '2016-01-15', 6250.00),
(88000010, 9000010, 'Wty Credit', '2016-01-15', 0.00),
(88000011, 9000011, 'Credit', '2016-01-17', 2500.00),
(88000012, 9000012, 'Credit', '2016-02-26', 5500.00);

SELECT d.drvNo, d.drvName, d.joinDate
FROM driver d
JOIN branch b ON d.brchNo = b.brchNo
WHERE b.brchName = 'Kuala Terengganu';

SELECT jobID,
       (SELECT descrip FROM job WHERE job.jobID = fleetDetails.jobID) AS jobDescription,
       chargeAmount
FROM fleetDetails
WHERE fleetNo = 9000003;

SELECT fd.fleetNo, j.descrip, fd.chargeAmount
FROM fleetDetails fd
INNER JOIN job j ON fd.jobID = j.jobID
WHERE fd.fleetNo = 9000003;

SELECT d.drvNo, d.drvName, f.fleetNo, f.fleetStat, v.platNum
FROM fleet f
JOIN driver d ON f.drvNo = d.drvNo
JOIN vehicle v ON f.vhclNo = v.vhclNo
WHERE f.fleetDate = '2016-01-15';

SELECT f.fleetNo, d.drvName, fd.jobID
FROM fleet f
JOIN driver d ON f.drvNo = d.drvNo
JOIN branch b ON d.brchNo = b.brchNo
JOIN billing bl ON bl.fleetNo = f.fleetNo
JOIN fleetDetails fd ON fd.fleetNo = f.fleetNo
WHERE bl.pymtType = 'Wty Credit'
  AND b.brchName = 'Besut';



