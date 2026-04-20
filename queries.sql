-- Add initial data for geologists
INSERT INTO geologists(first_name, last_name, specialization)
VALUES('Davit', 'Samkharadze', 'Underground Geologist'),
      ('Giorgi', 'Datuashvili', 'Underground Geologist'),
	  ('Levan', 'Gamrekeli', 'Underground Geologist'),
	  ('Sandro', 'Lominadze', 'Underground Geologist'),
	  ('Tornike', 'Dolidze', 'Drilling Geologist');

-- Add initial data for samples
INSERT INTO samples(type, sample_info,location, sampling_date)
VALUES('grab_sample', 'BK-3401', 'Lower Bolnisi', '2026-03-01' ),
      ('grab_sample', 'BK-3402', 'Lower Bolnisi', '2026-03-01' ),
	  ('grab_sample', 'BK-3406', 'Lower Bolnisi', '2026-03-02' ),
	  ('grab_sample', 'BK-3407', 'Lower Bolnisi', '2026-03-02' ),
	  ('grab_sample', 'BK-3410', 'Lower Bolnisi', '2026-03-03' ),
	  ('grab_sample', 'BK-3411', 'Lower Bolnisi', '2026-03-03' ),
	  ('grab_sample', 'BK-3414', 'Lower Bolnisi', '2026-03-04' ),
	  ('grab_sample', 'BK-3415', 'Lower Bolnisi', '2026-03-04' ),
	  ('grab_sample', 'BK-3416', 'Lower Bolnisi', '2026-03-04' ),
	  ('grab_sample', 'BK-3403', 'Upper Bolnisi', '2026-03-01' ),
	  ('grab_sample', 'BK-3404', 'Upper Bolnisi', '2026-03-01' ),
	  ('grab_sample', 'BK-3405', 'Upper Bolnisi', '2026-03-01' ),
	  ('grab_sample', 'BK-3408', 'Upper Bolnisi', '2026-03-02' ),
	  ('grab_sample', 'BK-3409', 'Upper Bolnisi', '2026-03-02' ),
	  ('grab_sample', 'BK-3412', 'Upper Bolnisi', '2026-03-03' ),
	  ('grab_sample', 'BK-3413', 'Upper Bolnisi', '2026-03-03' ),
	  ('grab_sample', 'BK-3417', 'Upper Bolnisi', '2026-03-04' ),
	  ('grab_sample', 'BK-3418', 'Upper Bolnisi', '2026-03-04' ),
	  ('grab_sample', 'BK-3419', 'Lower Bolnisi', '2026-03-05' ),
      ('grab_sample', 'BK-3420', 'Lower Bolnisi', '2026-03-05' ),
	  ('grab_sample', 'BK-3424', 'Lower Bolnisi', '2026-03-06' ),
	  ('grab_sample', 'BK-3425', 'Lower Bolnisi', '2026-03-06' ),
	  ('grab_sample', 'BK-3428', 'Lower Bolnisi', '2026-03-07' ),
	  ('grab_sample', 'BK-3429', 'Lower Bolnisi', '2026-03-07' ),
	  ('grab_sample', 'BK-3430', 'Lower Bolnisi', '2026-03-07' ),
	  ('grab_sample', 'BK-3433', 'Lower Bolnisi', '2026-03-08' ),
	  ('grab_sample', 'BK-3434', 'Lower Bolnisi', '2026-03-08' ),
	  ('grab_sample', 'BK-3421', 'Upper Bolnisi', '2026-03-05' ),
	  ('grab_sample', 'BK-3422', 'Upper Bolnisi', '2026-03-05' ),
	  ('grab_sample', 'BK-3423', 'Upper Bolnisi', '2026-03-05' ),
	  ('grab_sample', 'BK-3426', 'Upper Bolnisi', '2026-03-06' ),
	  ('grab_sample', 'BK-3427', 'Upper Bolnisi', '2026-03-06' ),
	  ('grab_sample', 'BK-3431', 'Upper Bolnisi', '2026-03-07' ),
	  ('grab_sample', 'BK-3432', 'Upper Bolnisi', '2026-03-07' ),
	  ('grab_sample', 'BK-3435', 'Upper Bolnisi', '2026-03-08' ),
	  ('grab_sample', 'BK-3436', 'Upper Bolnisi', '2026-03-08' ),
	  ('sludge_sample', 'BKSOLO-003-01', 'Upper Bolnisi', '2026-03-01' ),
	  ('sludge_sample', 'BKSOLO-003-02', 'Upper Bolnisi', '2026-03-01' ),
	  ('sludge_sample', 'BKSOLO-003-03', 'Upper Bolnisi', '2026-03-01' ),
	  ('sludge_sample', 'BKSOLO-003-04', 'Upper Bolnisi', '2026-03-01' ),
	  ('sludge_sample', 'BKSOLO-003-05', 'Upper Bolnisi', '2026-03-01' ),
	  ('sludge_sample', 'BKSOLO-004-01', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-02', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-03', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-04', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-05', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-06', 'Upper Bolnisi', '2026-03-02' ),
	  ('sludge_sample', 'BKSOLO-004-07', 'Upper Bolnisi', '2026-03-02' ),
	  ('core_sample', 'BKDDH-007-01', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-02', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-03', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-04', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-05', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-06', 'Upper Bolnisi', '2026-03-03' ),
	  ('core_sample', 'BKDDH-007-07', 'Upper Bolnisi', '2026-03-03' );

-- Associate geologists with collected samples
INSERT INTO sampling(geologist_id, sample_id)
VALUES(1,1),
	  (1,2),
	  (2,10),
	  (2,11),
	  (2,12),
	  (1,4),
	  (1,3),
	  (2,13),
	  (2,14),
	  (1,6),
	  (1,5),
	  (2,16),
	  (2,15),
	  (1,9),
	  (1,7),
	  (1,8),
	  (2,18),
	  (2,17),
	  (3,19),
	  (3,20),
	  (4,28),
	  (4,29),
	  (4,30),
	  (3,22),
	  (3,21),
	  (4,32),
	  (4,31),
	  (3,24),
	  (3,25),
	  (3,23),
	  (4,34),
	  (4,33),
	  (3,26),
	  (3,27),
	  (4,36),
	  (4,35),
	  (5,37),
	  (5,38),
	  (5,39),
	  (5,40),
	  (5,41),
	  (5,42),
	  (5,43),
	  (5,44),
	  (5,45),
	  (5,46),
	  (5,47),
	  (5,48),
	  (5,49),
	  (5,50),
	  (5,51),
	  (5,52),
	  (5,53),
	  (5,54),
	  (5,55);

-- Record overtime hours for geologists
	  INSERT INTO overtime(geologist_id, work_date, hours)
	  VALUES(5, '2026-03-06', 8),
	        (5, '2026-03-07', 8),
			(5, '2026-03-13', 8),
			(5, '2026-03-14', 8),
			(1, '2026-03-05', 12),
			(1, '2026-03-06', 12),
			(3, '2026-03-09', 12),
			(3, '2026-03-10', 12);

-- find grab samples by their location
			SELECT id, sample_info, sampling_date FROM samples
WHERE type='grab_sample' AND location='Lower Bolnisi';

-- Retrieve core samples based on specific criteria
SELECT id, sample_info, sampling_date FROM samples
WHERE type='core_sample' AND (location='Upper Bolnisi' OR location='Lower Bolnisi');

-- Find samples collected by a specific geologist using nested subqueries
SELECT type, sample_info, sampling_date FROM samples
WHERE id IN(
SELECT sample_id FROM sampling
WHERE geologist_id=(
SELECT id FROM geologists
WHERE first_name='Tornike' AND last_name='Dolidze'
)
);

-- Calculates the total number of samples collected by each geologists in March
SELECT geologists.first_name, geologists.last_name, samples.type, COUNT(samples.id) AS total_samples FROM geologists
JOIN sampling ON geologists.id=sampling.geologist_id
JOIN samples ON samples.id=sampling.sample_id
WHERE sampling_date BETWEEN '2026-03-01' AND '2026-03-31'
GROUP BY geologists.id, geologists.first_name, geologists.last_name, samples.type
ORDER BY total_samples DESC, geologists.first_name;

-- Summery of total overtime entries per geologist, order by frequency
SELECT geologists.first_name, geologists.last_name, COUNT(overtime.id) AS total_overtime FROM geologists
JOIN overtime ON geologists.id=overtime.geologist_id
GROUP BY geologists.id, geologists.first_name, geologists.last_name
ORDER BY total_overtime DESC;

-- Update sample status once they are delivered to the laboratory
UPDATE samples
SET is_in_lab=TRUE
WHERE id IN(37,38,39,40,41,42,43,44,45,46,47,48);

-- Remove an entry that was entered by mistake
DELETE FROM overtime
WHERE id=4;
