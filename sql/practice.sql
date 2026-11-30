-- ============================================================
-- Practice queries against MonitorDb
-- Tables: Equipment (Id, Name, Location)
--         Sensors   (Id, Name, Unit, EquipmentId -> Equipment.Id)
-- ============================================================


-- 1. INNER JOIN: each sensor with its equipment
SELECT s.Name AS Sensor,              -- AS renames the column in the output
       s.Unit,
       e.Name AS Equipment,           -- s and e are aliases, defined in FROM/JOIN below
       e.Location
FROM Sensors s                        -- start from Sensors and call it s
INNER JOIN Equipment e                -- bring in Equipment, called e
    ON s.EquipmentId = e.Id;          -- match rows where the foreign key equals the Id
-- Result: 4 rows. Fan D is missing because an inner join keeps only rows that
-- match on both sides, and Fan D has no sensors.


-- 2. LEFT JOIN: keep every piece of equipment, even without sensors
SELECT e.Name AS Equipment,
       s.Name AS Sensor
FROM Equipment e                      -- the "left" table: all of its rows are kept
LEFT JOIN Sensors s                   -- the "right" table: only matching rows are used
    ON s.EquipmentId = e.Id;
-- Result: 5 rows. Fan D appears with NULL for Sensor, because nothing matched.


-- 3. GROUP BY: one row per equipment, with a sensor count
SELECT e.Name AS Equipment,
       COUNT(s.Id) AS SensorCount     -- COUNT(column) skips NULLs, so Fan D counts 0
FROM Equipment e
LEFT JOIN Sensors s ON s.EquipmentId = e.Id
GROUP BY e.Name;                      -- collapse rows into one per equipment name
-- Result: 4 rows. GROUP BY collapses the rows. COUNT(*) would give Fan D a 1,
-- because the NULL row still counts as a row.


-- 4. WINDOW FUNCTIONS: keep every row and add group calculations beside it
SELECT e.Name AS Equipment,
       s.Name AS Sensor,
       COUNT(s.Id) OVER (PARTITION BY e.Id)
           AS SensorsOnEquipment,     -- count of sensors in this equipment's group;
                                      -- OVER makes it a window function, so rows are NOT collapsed
                                      -- PARTITION BY e.Id = one group per piece of equipment
       ROW_NUMBER() OVER (PARTITION BY e.Id ORDER BY s.Name)
           AS SensorNo                -- numbers the rows 1, 2, 3 within each group;
                                      -- the ORDER BY inside OVER sets the numbering order
FROM Equipment e
LEFT JOIN Sensors s ON s.EquipmentId = e.Id;
-- Result: 5 rows. Pump A has two rows (count 2, numbered 1 and 2). Fan D has count 0
-- but SensorNo 1, because ROW_NUMBER numbers the row even though the sensor is NULL.
-- Note: the ORDER BY inside OVER controls the numbering only. It does not sort the
-- result. To sort the output, add an ORDER BY at the very end of the query.