CREATE DATABASE app;
USE app;

CREATE TABLE Drivers (
	DriversName VARCHAR(100),
    trust_score INT CHECK (trust_score > 0 AND trust_score < 100),
    distance_km FLOAT,
    statusShipper VARCHAR(20)
);

-- INSERT INTO Drivers
-- VALUES
-- ('Quyen', 92, 1.3, 'AVAILABLE'),
-- ('Quynh', 60, 1.8, 'off'),
-- ('Nhu', 90, 1.3, 'AVAILABLE'),
-- ('Hien', 85, 1.9, 'AVAILABLE');

SELECT DriversName
FROM Drivers 
WHERE statusShipper = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC
LIMIT 1

-- trust_score INT CHECK (trust_score > 0 AND trust_score < 100): dùng để check trust_score không có số âm và không vượt quá 100