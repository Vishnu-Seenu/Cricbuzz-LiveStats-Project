-- ============================================================
-- Cricbuzz LiveStats - PostgreSQL Database Schema + Rich Sample Data
-- Run: psql cricbuzz_db < schema.sql
-- Designed so ALL 25 SQL practice questions return real results
-- ============================================================

-- DROP existing tables (clean slate)
DROP TABLE IF EXISTS fielding_stats   CASCADE;
DROP TABLE IF EXISTS bowling_stats    CASCADE;
DROP TABLE IF EXISTS batting_stats    CASCADE;
DROP TABLE IF EXISTS career_stats     CASCADE;
DROP TABLE IF EXISTS matches          CASCADE;
DROP TABLE IF EXISTS series           CASCADE;
DROP TABLE IF EXISTS players          CASCADE;
DROP TABLE IF EXISTS venues           CASCADE;
DROP TABLE IF EXISTS teams            CASCADE;

-- ────────────────────────────────────────────────────────────
-- 1. TEAMS
-- ────────────────────────────────────────────────────────────
CREATE TABLE teams (
    team_id    SERIAL PRIMARY KEY,
    team_name  VARCHAR(100) NOT NULL UNIQUE,
    country    VARCHAR(100),
    short_name VARCHAR(10),
    team_type  VARCHAR(20) DEFAULT 'International'
);

INSERT INTO teams (team_name, country, short_name) VALUES
('India',        'India',        'IND'),
('Australia',    'Australia',    'AUS'),
('England',      'England',      'ENG'),
('Pakistan',     'Pakistan',     'PAK'),
('South Africa', 'South Africa', 'SA'),
('New Zealand',  'New Zealand',  'NZ'),
('West Indies',  'West Indies',  'WI'),
('Sri Lanka',    'Sri Lanka',    'SL'),
('Bangladesh',   'Bangladesh',   'BAN'),
('Afghanistan',  'Afghanistan',  'AFG');

-- ────────────────────────────────────────────────────────────
-- 2. VENUES
-- ────────────────────────────────────────────────────────────
CREATE TABLE venues (
    venue_id         SERIAL PRIMARY KEY,
    venue_name       VARCHAR(200) NOT NULL,
    city             VARCHAR(100),
    country          VARCHAR(100),
    capacity         INTEGER,
    established_year INTEGER
);

INSERT INTO venues (venue_name, city, country, capacity, established_year) VALUES
('Narendra Modi Stadium',      'Ahmedabad',  'India',        132000, 1983),
('Eden Gardens',               'Kolkata',    'India',         68000, 1864),
('Wankhede Stadium',           'Mumbai',     'India',         33108, 1974),
('M. Chinnaswamy Stadium',     'Bengaluru',  'India',         40000, 1969),
('Rajiv Gandhi Intl. Stadium', 'Hyderabad',  'India',         55000, 2004),
('Melbourne Cricket Ground',   'Melbourne',  'Australia',    100024, 1853),
('Sydney Cricket Ground',      'Sydney',     'Australia',     48000, 1848),
('Adelaide Oval',              'Adelaide',   'Australia',     55000, 1871),
('Lords Cricket Ground',       'London',     'England',       31100, 1814),
('The Oval',                   'London',     'England',       26000, 1845),
('Gaddafi Stadium',            'Lahore',     'Pakistan',      60000, 1959),
('National Stadium Karachi',   'Karachi',    'Pakistan',      34228, 1955),
('Newlands Cricket Ground',    'Cape Town',  'South Africa',  25000, 1888),
('Eden Park',                  'Auckland',   'New Zealand',   50000, 1900),
('Kensington Oval',            'Bridgetown', 'West Indies',   28000, 1882),
('R. Premadasa Stadium',       'Colombo',    'Sri Lanka',     35000, 1986),
('Shere Bangla National Std',  'Dhaka',      'Bangladesh',    26000, 2006),
('Sharjah Cricket Stadium',    'Sharjah',    'UAE',           27000, 1982);

-- ────────────────────────────────────────────────────────────
-- 3. PLAYERS
-- ────────────────────────────────────────────────────────────
CREATE TABLE players (
    player_id     SERIAL PRIMARY KEY,
    full_name     VARCHAR(200) NOT NULL,
    date_of_birth DATE,
    country       VARCHAR(100),
    playing_role  VARCHAR(50),
    batting_style VARCHAR(50),
    bowling_style VARCHAR(100),
    team_id       INTEGER REFERENCES teams(team_id),
    jersey_number INTEGER,
    is_active     BOOLEAN DEFAULT TRUE
);

INSERT INTO players (full_name, date_of_birth, country, playing_role, batting_style, bowling_style, team_id) VALUES
('Virat Kohli',       '1988-11-05', 'India',        'Batsman',       'Right-hand bat', 'Right-arm medium',         1),
('Rohit Sharma',      '1987-04-30', 'India',        'Batsman',       'Right-hand bat', 'Right-arm off-break',      1),
('Jasprit Bumrah',    '1993-12-06', 'India',        'Bowler',        'Right-hand bat', 'Right-arm fast',           1),
('Ravindra Jadeja',   '1988-12-06', 'India',        'All-rounder',   'Left-hand bat',  'Slow left-arm orthodox',   1),
('KL Rahul',          '1992-04-18', 'India',        'Wicket-keeper', 'Right-hand bat', 'Right-arm off-break',      1),
('Hardik Pandya',     '1993-10-11', 'India',        'All-rounder',   'Right-hand bat', 'Right-arm fast-medium',    1),
('Shubman Gill',      '1999-09-08', 'India',        'Batsman',       'Right-hand bat', 'Right-arm off-break',      1),
('Mohammed Siraj',    '1994-03-13', 'India',        'Bowler',        'Right-hand bat', 'Right-arm fast-medium',    1),
('Steve Smith',       '1989-06-02', 'Australia',    'Batsman',       'Right-hand bat', 'Right-arm leg-break',      2),
('Pat Cummins',       '1993-05-08', 'Australia',    'All-rounder',   'Right-hand bat', 'Right-arm fast',           2),
('David Warner',      '1986-10-27', 'Australia',    'Batsman',       'Left-hand bat',  'Right-arm off-break',      2),
('Mitchell Starc',    '1990-01-30', 'Australia',    'Bowler',        'Left-hand bat',  'Left-arm fast',            2),
('Glenn Maxwell',     '1988-10-14', 'Australia',    'All-rounder',   'Right-hand bat', 'Right-arm off-break',      2),
('Travis Head',       '1993-12-29', 'Australia',    'Batsman',       'Left-hand bat',  'Right-arm off-break',      2),
('Joe Root',          '1990-12-30', 'England',      'Batsman',       'Right-hand bat', 'Right-arm off-break',      3),
('Ben Stokes',        '1991-06-04', 'England',      'All-rounder',   'Left-hand bat',  'Right-arm fast-medium',    3),
('James Anderson',    '1982-07-30', 'England',      'Bowler',        'Right-hand bat', 'Right-arm swing',          3),
('Jonny Bairstow',    '1989-09-26', 'England',      'Wicket-keeper', 'Right-hand bat', 'Right-arm medium',         3),
('Stuart Broad',      '1986-06-24', 'England',      'Bowler',        'Right-hand bat', 'Right-arm fast-medium',    3),
('Babar Azam',        '1994-10-15', 'Pakistan',     'Batsman',       'Right-hand bat', 'Right-arm off-break',      4),
('Shaheen Afridi',    '2000-04-06', 'Pakistan',     'Bowler',        'Left-hand bat',  'Left-arm fast',            4),
('Mohammad Rizwan',   '1992-06-01', 'Pakistan',     'Wicket-keeper', 'Right-hand bat', 'Right-arm medium',         4),
('Kane Williamson',   '1990-08-08', 'New Zealand',  'Batsman',       'Right-hand bat', 'Right-arm off-break',      6),
('Trent Boult',       '1989-07-22', 'New Zealand',  'Bowler',        'Right-hand bat', 'Left-arm fast-medium',     6),
('Quinton de Kock',   '1992-12-17', 'South Africa', 'Wicket-keeper', 'Left-hand bat',  'Right-arm medium',         5),
('Kagiso Rabada',     '1995-05-25', 'South Africa', 'Bowler',        'Right-hand bat', 'Right-arm fast',           5),
('Kieron Pollard',    '1987-05-12', 'West Indies',  'All-rounder',   'Right-hand bat', 'Right-arm fast-medium',    7),
('Dimuth Karunaratne','1988-04-21', 'Sri Lanka',    'Batsman',       'Left-hand bat',  'Right-arm medium',         8),
('Shakib Al Hasan',   '1987-03-24', 'Bangladesh',   'All-rounder',   'Left-hand bat',  'Slow left-arm orthodox',   9),
('Rashid Khan',       '1998-09-20', 'Afghanistan',  'Bowler',        'Right-hand bat', 'Right-arm leg-break',      10);

-- ────────────────────────────────────────────────────────────
-- 4. SERIES
-- ────────────────────────────────────────────────────────────
CREATE TABLE series (
    series_id     SERIAL PRIMARY KEY,
    series_name   VARCHAR(200) NOT NULL,
    host_country  VARCHAR(100),
    match_type    VARCHAR(20),
    start_date    DATE,
    end_date      DATE,
    total_matches INTEGER
);

INSERT INTO series (series_name, host_country, match_type, start_date, end_date, total_matches) VALUES
('ICC Cricket World Cup 2023',       'India',       'ODI',   '2023-10-05', '2023-11-19', 48),
('ICC T20 World Cup 2024',           'West Indies', 'T20I',  '2024-06-01', '2024-06-29', 55),
('Border-Gavaskar Trophy 2023-24',   'India',       'Test',  '2024-02-09', '2024-03-11',  5),
('India vs England ODI Series 2024', 'India',       'ODI',   '2024-02-06', '2024-02-12',  3),
('Australia vs Pakistan Test 2024',  'Australia',   'Test',  '2024-01-04', '2024-01-26',  3),
('SA vs India T20I 2023',            'South Africa','T20I',  '2023-09-28', '2023-10-03',  3),
('Asia Cup 2023',                    'Pakistan',    'ODI',   '2023-08-30', '2023-09-17', 13),
('ICC Test Championship 2023-25',    'Various',     'Test',  '2023-06-01', '2025-05-31', 69),
('New Zealand vs Bangladesh 2024',   'New Zealand', 'ODI',   '2024-01-13', '2024-01-23',  3),
('India vs Australia T20 2024',      'India',       'T20I',  '2024-11-22', '2024-12-01',  5);

-- ────────────────────────────────────────────────────────────
-- 5. MATCHES
-- ────────────────────────────────────────────────────────────
CREATE TABLE matches (
    match_id          SERIAL PRIMARY KEY,
    series_id         INTEGER REFERENCES series(series_id),
    match_description VARCHAR(200),
    match_format      VARCHAR(20),
    team1_id          INTEGER REFERENCES teams(team_id),
    team2_id          INTEGER REFERENCES teams(team_id),
    venue_id          INTEGER REFERENCES venues(venue_id),
    match_date        TIMESTAMP,
    toss_winner_id    INTEGER REFERENCES teams(team_id),
    toss_decision     VARCHAR(10),
    winning_team_id   INTEGER REFERENCES teams(team_id),
    victory_margin    VARCHAR(50),
    victory_type      VARCHAR(20),
    status            VARCHAR(30)
);

INSERT INTO matches (series_id,match_description,match_format,team1_id,team2_id,venue_id,match_date,toss_winner_id,toss_decision,winning_team_id,victory_margin,victory_type,status) VALUES
(1,'IND vs AUS - CWC Final',        'ODI', 1,2,1, '2023-11-19 14:00',2,'bat',  1,'6','wickets','completed'),
(1,'IND vs PAK - CWC Group',        'ODI', 1,4,1, '2023-10-14 14:00',1,'bat',  1,'7','wickets','completed'),
(1,'ENG vs AUS - CWC Group',        'ODI', 3,2,2, '2023-10-20 14:00',3,'bowl', 2,'33','runs',   'completed'),
(1,'SA vs NZ - CWC Semifinal',      'ODI', 5,6,3, '2023-11-15 14:00',5,'bat',  NULL,NULL,NULL,  'completed'),
(1,'IND vs NZ - CWC Semifinal',     'ODI', 1,6,3, '2023-11-15 10:00',1,'bat',  1,'70','runs',   'completed'),
(1,'AUS vs PAK - CWC Group',        'ODI', 2,4,6, '2023-10-20 10:00',2,'bat',  2,'62','runs',   'completed'),
(1,'SL vs AFG - CWC Group',         'ODI', 8,10,5,'2023-10-02 14:00',10,'bowl',10,'8','wickets','completed'),
(2,'IND vs PAK - T20 WC',           'T20I',1,4,15,'2024-06-09 18:30',4,'bowl', 1,'6','runs',    'completed'),
(2,'AUS vs ENG - T20 WC',           'T20I',2,3,11,'2024-06-08 18:30',3,'bat',  2,'36','runs',   'completed'),
(2,'SA vs AFG - T20 WC Semifinal',  'T20I',5,10,15,'2024-06-26 18:30',10,'bowl',10,'9','wickets','completed'),
(2,'IND vs SA - T20 WC Final',      'T20I',1,5,15,'2024-06-29 20:00',5,'bowl', 1,'7','runs',    'completed'),
(3,'IND vs AUS - 1st Test',         'Test',1,2,1, '2024-02-09 09:00',2,'bat',  1,'132','runs',  'completed'),
(3,'IND vs AUS - 2nd Test',         'Test',1,2,5, '2024-02-16 09:00',1,'bat',  1,'106','runs',  'completed'),
(3,'IND vs AUS - 3rd Test',         'Test',1,2,2, '2024-03-01 09:00',2,'bowl', 2,'9','wickets', 'completed'),
(3,'IND vs AUS - 4th Test',         'Test',1,2,1, '2024-03-07 09:00',1,'bat',  1,'64','runs',   'completed'),
(4,'IND vs ENG - 1st ODI',          'ODI', 1,3,3, '2024-02-06 13:30',1,'bat',  1,'5','wickets','completed'),
(4,'IND vs ENG - 2nd ODI',          'ODI', 1,3,4, '2024-02-09 13:30',3,'bowl', 3,'34','runs',   'completed'),
(4,'IND vs ENG - 3rd ODI',          'ODI', 1,3,5, '2024-02-12 13:30',1,'bat',  1,'7','wickets','completed'),
(5,'AUS vs PAK - 1st Test',         'Test',2,4,6, '2024-01-04 09:00',2,'bat',  2,'48','runs',   'completed'),
(5,'AUS vs PAK - 2nd Test',         'Test',2,4,7, '2024-01-12 09:00',4,'bowl', 2,'79','runs',   'completed'),
(1,'ENG vs AFG - CWC Group',        'ODI', 3,10,1,'2023-10-15 14:00',3,'bat',  3,'69','runs',   'completed'),
(2,'ENG vs WI - T20 WC close',      'T20I',3,7,15,'2024-06-08 14:00',7,'bowl', 7,'1','wickets','completed'),
(2,'PAK vs BAN - T20 WC close',     'T20I',4,9,15,'2024-06-06 14:00',4,'bat',  4,'3','wickets','completed'),
(10,'IND vs AUS - T20 1st',         'T20I',1,2,1, '2024-11-22 19:00',1,'bat',  1,'6','wickets','completed'),
(10,'IND vs AUS - T20 2nd',         'T20I',1,2,2, '2024-11-24 19:00',2,'bowl', 2,'21','runs',  'completed'),
(10,'IND vs AUS - T20 3rd',         'T20I',1,2,3, '2024-11-27 19:00',1,'bat',  1,'2','wickets','completed'),
(4,'IND vs ENG - T20 Series 1st',   'T20I',1,3,3, '2025-02-22 19:00',NULL,NULL,NULL,NULL,NULL, 'upcoming'),
(4,'AUS vs NZ - ODI 2025',          'ODI', 2,6,6, '2025-03-01 09:00',NULL,NULL,NULL,NULL,NULL, 'upcoming');

-- ────────────────────────────────────────────────────────────
-- 6. CAREER STATS
-- ────────────────────────────────────────────────────────────
CREATE TABLE career_stats (
    career_stat_id  SERIAL PRIMARY KEY,
    player_id       INTEGER REFERENCES players(player_id),
    format          VARCHAR(20) NOT NULL,
    matches_played  INTEGER DEFAULT 0,
    innings_batted  INTEGER DEFAULT 0,
    total_runs      INTEGER DEFAULT 0,
    highest_score   INTEGER DEFAULT 0,
    batting_average DECIMAL(6,2),
    strike_rate     DECIMAL(6,2),
    centuries       INTEGER DEFAULT 0,
    half_centuries  INTEGER DEFAULT 0,
    fours           INTEGER DEFAULT 0,
    sixes           INTEGER DEFAULT 0,
    innings_bowled  INTEGER DEFAULT 0,
    overs_bowled    DECIMAL(8,1) DEFAULT 0,
    total_wickets   INTEGER DEFAULT 0,
    bowling_average DECIMAL(6,2),
    economy_rate    DECIMAL(5,2),
    best_bowling    VARCHAR(10),
    five_wicket_hauls INTEGER DEFAULT 0,
    catches         INTEGER DEFAULT 0,
    stumpings       INTEGER DEFAULT 0,
    UNIQUE(player_id, format)
);

INSERT INTO career_stats
(player_id,format,matches_played,innings_batted,total_runs,highest_score,batting_average,strike_rate,centuries,half_centuries,fours,sixes,total_wickets,bowling_average,economy_rate,best_bowling,five_wicket_hauls,catches,stumpings) VALUES
-- Virat Kohli
(1,'ODI', 295,280,13906,183,58.18,93.25,50,72,1412,250,4,166.25,6.32,'1-15',0,109,0),
(1,'Test',113,193, 8848,254,48.63,55.72,29,30, 967, 28,0,NULL,  NULL, NULL, 0, 98,0),
(1,'T20I',125,115, 4188,122,52.35,137.26,1,38, 382,131,0,NULL,  NULL, NULL, 0, 43,0),
-- Rohit Sharma
(2,'ODI', 264,253,10709,264,48.96,89.37,31,55,1053,278,8,90.63,5.42,'2-27',0,107,0),
(2,'Test', 67,114, 4301,212,44.80,57.45,12,18, 471, 60,0,NULL,  NULL, NULL, 0, 60,0),
(2,'T20I',159,150, 4231,118,32.05,139.25,5,32, 389,189,0,NULL,  NULL, NULL, 0, 52,0),
-- Jasprit Bumrah
(3,'ODI', 92, 38,  292, 35,10.78,88.46,0,0,  26,  8,149,24.31,4.63,'5-27',1,21,0),
(3,'Test', 38, 50,  185, 28, 6.33,46.25,0,0,  18,  2,163,19.41,2.87,'6-19',6,12,0),
(3,'T20I', 75, 20,   78, 10, 5.20,83.87,0,0,   5,  2, 89,20.15,6.24,'3-22',0,15,0),
-- Ravindra Jadeja
(4,'ODI',196,126, 2631, 87,32.27,86.94,0,15, 248, 60,220,36.99,4.97,'5-36',2,104,0),
(4,'Test', 78,107, 2868,175,37.22,50.41,3,15, 311, 38,299,24.13,2.58,'7-42',4,135,0),
(4,'T20I', 74, 51,  530, 46,18.27,127.40,0,1,  47, 17, 54,29.62,7.07,'3-15',0, 29,0),
-- Hardik Pandya
(6,'ODI',118, 86, 2267,92,33.34,116.64,0,14, 191, 98,133,33.18,5.40,'5-24',2, 53,0),
(6,'T20I',117, 97, 1938, 71,32.30,147.26,0,13, 139,109, 84,30.52,8.00,'4-16',0, 41,0),
-- Steve Smith
(9,'ODI', 162,151, 4480,164,43.49,85.92,11,28, 380, 78,3,166.33,4.35,'2-8', 0, 67,0),
(9,'Test',112,196, 9188,239,57.43,55.36,32,36, 987, 69,0,NULL,  NULL, NULL, 0,108,0),
(9,'T20I', 70, 63, 1552, 90,29.28,123.52,0,7,  138, 56,0,NULL,  NULL, NULL, 0, 25,0),
-- Pat Cummins
(10,'ODI',116, 66, 1021, 73,21.27,89.51,0,2,   82, 36,214,28.74,5.39,'5-70',4, 38,0),
(10,'Test', 63, 90,  977, 66,15.83,52.61,0,1,  73, 20,257,21.25,2.82,'7-23',7, 31,0),
(10,'T20I', 57, 30,  328, 46,15.61,113.88,0,0,  26, 14, 76,24.80,7.83,'3-13',0, 14,0),
-- David Warner
(11,'ODI',161,157, 6932,179,45.60,96.99,22,32, 751,169,0,NULL,  NULL, NULL, 0, 52,0),
(11,'Test',112,203, 8786,335,44.59,71.23,26,37, 997,107,0,NULL,  NULL, NULL, 0, 75,0),
(11,'T20I', 99, 99, 3277,100,32.09,143.07,1,23, 310,156,0,NULL,  NULL, NULL, 0, 31,0),
-- Mitchell Starc
(12,'ODI',130, 76,  826, 52,15.40,100.12,0,1,  63, 27,235,26.08,5.17,'6-28',6, 44,0),
(12,'Test', 79,107,  919, 99,15.32,67.23,0,2,  68, 17,324,27.57,3.21,'6-50',9, 37,0),
(12,'T20I', 58, 22,  128, 27,10.67,106.67,0,0,  10,  5, 76,22.54,7.73,'3-15',0, 14,0),
-- Glenn Maxwell
(13,'ODI',141,118, 4167,201,36.01,123.59,5,21, 387,175, 77,39.57,5.05,'4-40',0, 59,0),
(13,'T20I',110,100, 2747,145,34.34,155.66,3,17, 214,157, 43,37.56,7.67,'3-11',0, 41,0),
-- Joe Root
(15,'ODI',163,156, 6919,228,46.41,86.56,16,45, 676,112, 26,64.31,4.68,'4-87',0, 84,0),
(15,'Test',144,261,12501,254,50.00,55.81,34,62,1267,124, 44,51.41,2.94,'5-8', 1,150,0),
(15,'T20I', 32, 32,  893, 90,32.26,125.84,0,5,  81, 26,  4,61.50,7.05,'1-9', 0, 14,0),
-- Ben Stokes
(16,'ODI',116, 97, 2919,182,38.93,95.95,3,21, 270,117, 74,41.37,5.56,'4-23',0, 54,0),
(16,'Test',105,180, 6369,258,37.74,57.17,13,36, 583, 88,195,32.01,3.41,'6-22',5, 83,0),
(16,'T20I', 38, 33,  441, 47,15.75,119.51,0,1,  36, 22, 20,45.45,7.43,'3-26',0, 16,0),
-- James Anderson
(17,'ODI',194, 92,  273, 35, 4.59,56.04,0,0,  21,  4,269,29.23,5.10,'5-23',1, 73,0),
(17,'Test',188,261, 1270, 81,10.23,47.12,0,0,  91, 14,703,26.45,2.74,'7-42',3, 94,0),
-- Babar Azam
(20,'ODI',104, 99, 5187,158,57.63,88.33,19,35, 511,101,0,NULL,  NULL, NULL, 0, 43,0),
(20,'Test', 61,107, 4031,196,45.24,52.31, 9,23, 369, 67,0,NULL,  NULL, NULL, 0, 31,0),
(20,'T20I',124,120, 4003,122,43.51,128.71,3,36, 388,121,0,NULL,  NULL, NULL, 0, 48,0),
-- Shaheen Afridi
(21,'ODI', 66, 31,  213, 34,10.65,90.25,0,0,  15,  7,144,24.74,5.13,'7-15',2, 19,0),
(21,'Test', 38, 51,  215, 22, 7.44,53.88,0,0,  14,  5,141,22.02,2.64,'6-23',4, 12,0),
(21,'T20I', 71, 22,   60,  8, 6.00,93.75,0,0,   3,  2, 95,20.58,6.82,'4-22',0, 18,0),
-- Kane Williamson
(23,'ODI',163,157, 7013,148,47.38,80.44,14,47, 673,119, 37,60.92,4.96,'4-22',0, 88,0),
(23,'Test', 96,164, 7684,251,54.15,52.36,26,36, 784, 83, 21,56.71,2.97,'4-44',0,105,0),
(23,'T20I', 93, 89, 2265, 95,32.36,126.34,0,13, 202, 79,  3,77.00,7.32,'1-3', 0, 37,0),
-- Kagiso Rabada
(26,'ODI', 98, 47,  571, 46,17.31,98.28,0,0,  48, 23,159,27.76,5.36,'5-39',1, 33,0),
(26,'Test', 58, 80,  599, 38,11.73,66.56,0,0,  44, 18,255,24.93,3.24,'7-112',5,26,0),
(26,'T20I', 61, 20,  110, 22, 8.46,112.24,0,0,  9,  5, 87,21.55,7.66,'4-17',0, 16,0),
-- Shakib Al Hasan (All-rounder > 1000 runs & 50 wickets across formats)
(29,'ODI',248,228, 7430,134,37.32,83.25,9,54, 722,168,305,29.43,4.49,'5-29',5,106,0),
(29,'Test', 70,120, 4534,217,38.43,56.22,8,30, 431, 87,246,31.16,2.64,'7-36',7, 74,0),
(29,'T20I',122,113, 2283, 84,23.54,120.19,0,11, 196, 94,135,21.43,6.72,'4-9', 0, 41,0),
-- Rashid Khan
(30,'ODI', 90, 45,  547, 60,17.64,132.45,0,2,  41, 30,182,19.57,4.19,'7-18',9, 40,0),
(30,'T20I',100, 57,  574, 48,15.51,152.38,0,1,  39, 28,144,15.93,6.23,'5-3', 2, 28,0),
-- Quinton de Kock
(25,'ODI',164,159, 6770,178,45.10,96.31,17,38, 681,178,0,NULL,  NULL, NULL, 0, 146,50),
(25,'Test', 54, 96, 3600,129,40.91,57.22,5,22, 342, 68,0,NULL,  NULL, NULL, 0, 134,12),
(25,'T20I', 79, 76, 2237, 79,30.64,136.62,0,17, 198, 93,0,NULL,  NULL, NULL, 0,  86,18);

-- ────────────────────────────────────────────────────────────
-- 7. BATTING STATS (per-match)
-- ────────────────────────────────────────────────────────────
CREATE TABLE batting_stats (
    stat_id          SERIAL PRIMARY KEY,
    match_id         INTEGER REFERENCES matches(match_id),
    player_id        INTEGER REFERENCES players(player_id),
    innings_number   INTEGER,
    batting_position INTEGER,
    runs_scored      INTEGER DEFAULT 0,
    balls_faced      INTEGER DEFAULT 0,
    fours            INTEGER DEFAULT 0,
    sixes            INTEGER DEFAULT 0,
    strike_rate      DECIMAL(6,2),
    dismissal_type   VARCHAR(50),
    format           VARCHAR(20)
);

INSERT INTO batting_stats (match_id,player_id,innings_number,batting_position,runs_scored,balls_faced,fours,sixes,strike_rate,dismissal_type,format) VALUES
-- Match 1: IND vs AUS CWC Final
(1,2,2,1,47, 40,6,2,117.50,'bowled','ODI'),
(1,7,2,2,80, 91,6,4, 87.91,'lbw','ODI'),
(1,1,2,3,54, 63,5,1, 85.71,'caught','ODI'),
(1,11,1,1, 7, 15,0,0, 46.67,'lbw','ODI'),
(1,9, 1,3,58, 65,5,2, 89.23,'caught','ODI'),
(1,13,1,5,201,128,21,10,157.03,'not out','ODI'),
-- Match 2: IND vs PAK
(2,2,2,1,87, 74,6,4,117.57,'not out','ODI'),
(2,7,2,2,31, 38,3,1, 81.58,'caught','ODI'),
(2,1,2,3,16, 14,2,0,114.29,'caught','ODI'),
(2,20,1,1,10, 16,1,0, 62.50,'lbw','ODI'),
(2,22,1,3,67, 81,6,2, 82.72,'run out','ODI'),
-- Match 3: ENG vs AUS
(3,15,1,3,46, 57,4,1, 80.70,'caught','ODI'),
(3,16,1,5,43, 38,3,2,113.16,'not out','ODI'),
(3,11,2,1,76, 82,7,3, 92.68,'caught','ODI'),
(3,13,2,5,63, 41,4,5,153.66,'not out','ODI'),
-- Match 5: IND vs NZ Semifinal
(5,2,1,1,47, 56,4,2, 83.93,'bowled','ODI'),
(5,7,1,2,80, 91,6,4, 87.91,'lbw','ODI'),
(5,1,1,3,117,120,12,3, 97.50,'caught','ODI'),
(5,23,2,1,78, 96,7,1, 81.25,'caught','ODI'),
-- Match 8: IND vs PAK T20
(8,2,2,1, 0,  2,0,0,  0.00,'bowled','T20I'),
(8,1,2,3,76, 59,9,2,128.81,'not out','T20I'),
(8,5,2,2,22, 20,2,1,110.00,'caught','T20I'),
(8,20,1,1,13, 12,2,0,108.33,'caught','T20I'),
(8,22,1,3,46, 34,3,3,135.29,'not out','T20I'),
-- Match 11: IND vs SA T20 WC Final
(11,2,2,1, 9, 10,1,0, 90.00,'caught','T20I'),
(11,1,2,3,76, 60,7,4,126.67,'not out','T20I'),
(11,5,2,2,32, 22,4,1,145.45,'lbw','T20I'),
(11,25,1,1,39, 33,3,2,118.18,'caught','T20I'),
-- Match 12: IND vs AUS 1st Test
(12,1,1,3,144,209,12,2, 68.90,'caught','Test'),
(12,2,1,1,131,192,11,3, 68.23,'caught','Test'),
(12,9,2,3, 25, 47,2,0, 53.19,'bowled','Test'),
(12,10,2,9, 38, 64,3,0, 59.38,'not out','Test'),
-- Match 16: IND vs ENG 1st ODI
(16,1,1,3,83, 97,8,1, 85.57,'caught','ODI'),
(16,2,1,1,56, 61,5,2, 91.80,'run out','ODI'),
(16,15,2,3,61, 79,5,1, 77.22,'caught','ODI'),
(16,18,2,2,44, 38,4,2,115.79,'bowled','ODI'),
-- Match 17: IND vs ENG 2nd ODI
(17,15,1,3,119,136,11,2, 87.50,'not out','ODI'),
(17,16,1,5,99, 98,8,3,101.02,'caught','ODI'),
(17,1,2,3,31, 42,3,0, 73.81,'bowled','ODI'),
(17,7,2,1,46, 53,5,1, 86.79,'lbw','ODI'),
-- Match 18: IND vs ENG 3rd ODI
(18,1,1,3,95, 104,8,2, 91.35,'caught','ODI'),
(18,2,1,1,72, 78,6,3, 92.31,'bowled','ODI'),
(18,15,2,3,67, 85,5,1, 78.82,'caught','ODI'),
(18,16,2,5,44, 39,4,2,112.82,'not out','ODI'),
-- Match 22: ENG vs WI T20 (close, WI won 1 wkt)
(22,16,1,5,82, 51,7,4,160.78,'not out','T20I'),
(22,15,1,3,41, 35,4,2,117.14,'caught','T20I'),
(22,27,2,5,58, 43,4,3,134.88,'not out','T20I'),
-- Match 24: IND vs AUS T20 1st
(24,2,1,1,41, 29,4,3,141.38,'caught','T20I'),
(24,1,1,3,63, 48,6,3,131.25,'not out','T20I'),
(24,9,2,3,22, 18,2,1,122.22,'bowled','T20I'),
(24,11,2,1,14, 12,1,1,116.67,'caught','T20I'),
-- Match 25: IND vs AUS T20 2nd
(25,11,1,1,68, 44,6,4,154.55,'not out','T20I'),
(25,9,1,3,38, 32,3,2,118.75,'caught','T20I'),
(25,2,2,1,27, 22,3,1,122.73,'bowled','T20I'),
(25,1,2,3,44, 38,4,2,115.79,'caught','T20I'),
-- Match 26: IND vs AUS T20 3rd
(26,1,1,3,88, 62,8,5,141.94,'not out','T20I'),
(26,2,1,1,52, 37,5,3,140.54,'caught','T20I'),
(26,13,2,5,49, 34,4,3,144.12,'not out','T20I'),
(26,14,2,1,63, 45,5,4,140.00,'caught','T20I');

-- ────────────────────────────────────────────────────────────
-- 8. BOWLING STATS (per-match)
-- ────────────────────────────────────────────────────────────
CREATE TABLE bowling_stats (
    stat_id        SERIAL PRIMARY KEY,
    match_id       INTEGER REFERENCES matches(match_id),
    player_id      INTEGER REFERENCES players(player_id),
    innings_number INTEGER,
    overs_bowled   DECIMAL(5,1),
    maidens        INTEGER DEFAULT 0,
    runs_conceded  INTEGER DEFAULT 0,
    wickets        INTEGER DEFAULT 0,
    economy_rate   DECIMAL(5,2),
    no_balls       INTEGER DEFAULT 0,
    wides          INTEGER DEFAULT 0,
    format         VARCHAR(20)
);

INSERT INTO bowling_stats (match_id,player_id,innings_number,overs_bowled,maidens,runs_conceded,wickets,economy_rate,format) VALUES
-- Match 1: IND vs AUS CWC Final
(1,3,1,10,1,41,2,4.10,'ODI'),
(1,4,1,9,0,43,2,4.78,'ODI'),
(1,6,1,8,0,51,1,6.38,'ODI'),
(1,10,2,10,0,59,2,5.90,'ODI'),
(1,12,2,10,1,34,3,3.40,'ODI'),
-- Match 2: IND vs PAK
(2,3,1,10,2,22,2,2.20,'ODI'),
(2,4,1,9,1,37,1,4.11,'ODI'),
(2,21,2,10,0,44,1,4.40,'ODI'),
-- Match 3: ENG vs AUS
(3,17,1,10,1,42,3,4.20,'ODI'),
(3,12,2,10,0,51,2,5.10,'ODI'),
(3,10,1,8,0,48,2,6.00,'ODI'),
-- Match 5: IND vs NZ Semifinal  (venue_id=3, London Oval)
(5,3,2,10,3,26,3,2.60,'ODI'),
(5,4,2,9,1,37,2,4.11,'ODI'),
(5,24,1,10,0,52,1,5.20,'ODI'),
-- Match 8: IND vs PAK T20
(8,3,1,4,0,14,2,3.50,'T20I'),
(8,6,1,3,0,21,1,7.00,'T20I'),
(8,21,2,4,0,26,1,6.50,'T20I'),
-- Match 11: IND vs SA T20 Final
(11,3,1,4,1,12,2,3.00,'T20I'),
(11,6,1,3,0,18,1,6.00,'T20I'),
(11,26,2,4,0,17,2,4.25,'T20I'),
-- Match 12: IND vs AUS 1st Test
(12,3,2,26,8,62,5,2.38,'Test'),
(12,4,2,24,7,54,3,2.25,'Test'),
(12,10,1,25,6,71,4,2.84,'Test'),
(12,12,1,28,9,55,5,1.96,'Test'),
-- Match 16: IND vs ENG 1st ODI (venue 3, Chinnaswamy)
(16,3,2,10,2,31,3,3.10,'ODI'),
(16,6,2,7,0,44,2,6.29,'ODI'),
(16,17,1,10,1,47,2,4.70,'ODI'),
(16,19,1,10,0,52,1,5.20,'ODI'),
-- Match 17: IND vs ENG 2nd ODI (venue 4, Chinnaswamy)
(17,3,2,10,1,38,2,3.80,'ODI'),
(17,8,2,9,0,47,1,5.22,'ODI'),
(17,17,1,10,2,41,3,4.10,'ODI'),
(17,16,1,6,0,33,1,5.50,'ODI'),
-- Match 18: IND vs ENG 3rd ODI (venue 5, Hyderabad)
(18,3,2,10,2,28,3,2.80,'ODI'),
(18,8,2,9,0,41,1,4.56,'ODI'),
(18,17,1,10,1,44,2,4.40,'ODI'),
(18,19,1,10,0,55,1,5.50,'ODI'),
-- Match 24: T20 1st (venue 1, same as match 1 - for Q14 venue analysis)
(24,3,2,4,0,18,2,4.50,'T20I'),
(24,6,2,3,0,22,1,7.33,'T20I'),
(24,10,1,4,0,31,1,7.75,'T20I'),
(24,12,1,4,0,24,2,6.00,'T20I'),
-- Match 25: T20 2nd
(25,3,1,4,1,14,3,3.50,'T20I'),
(25,6,1,3,0,19,1,6.33,'T20I'),
(25,10,2,4,0,26,2,6.50,'T20I'),
-- Match 26: T20 3rd
(26,3,2,4,0,16,2,4.00,'T20I'),
(26,6,2,3,0,25,1,8.33,'T20I'),
(26,13,1,4,0,28,1,7.00,'T20I');

-- ────────────────────────────────────────────────────────────
-- 9. FIELDING STATS
-- ────────────────────────────────────────────────────────────
CREATE TABLE fielding_stats (
    stat_id        SERIAL PRIMARY KEY,
    match_id       INTEGER REFERENCES matches(match_id),
    player_id      INTEGER REFERENCES players(player_id),
    innings_number INTEGER,
    catches        INTEGER DEFAULT 0,
    stumpings      INTEGER DEFAULT 0,
    run_outs       INTEGER DEFAULT 0,
    format         VARCHAR(20)
);

INSERT INTO fielding_stats (match_id,player_id,innings_number,catches,stumpings,run_outs,format) VALUES
(1, 5,1,2,0,0,'ODI'),
(1, 4,1,1,0,1,'ODI'),
(2, 5,1,1,0,0,'ODI'),
(5, 5,2,1,0,1,'ODI'),
(8, 5,1,2,1,0,'T20I'),
(11,5,1,1,1,0,'T20I'),
(12,5,1,2,0,0,'Test'),
(16,5,2,1,1,0,'ODI'),
(17,5,2,2,0,0,'ODI'),
(18,5,1,1,0,1,'ODI'),
(3,18,2,1,1,0,'ODI'),
(24,5,1,2,1,0,'T20I'),
(25,5,2,1,0,0,'T20I'),
(26,5,1,1,1,0,'T20I');

-- ────────────────────────────────────────────────────────────
-- INDEXES
-- ────────────────────────────────────────────────────────────
CREATE INDEX idx_players_country ON players(country);
CREATE INDEX idx_players_role    ON players(playing_role);
CREATE INDEX idx_matches_format  ON matches(match_format);
CREATE INDEX idx_matches_date    ON matches(match_date);
CREATE INDEX idx_matches_status  ON matches(status);
CREATE INDEX idx_batting_player  ON batting_stats(player_id);
CREATE INDEX idx_batting_match   ON batting_stats(match_id);
CREATE INDEX idx_bowling_player  ON bowling_stats(player_id);
CREATE INDEX idx_bowling_match   ON bowling_stats(match_id);
CREATE INDEX idx_career_player   ON career_stats(player_id);
CREATE INDEX idx_career_format   ON career_stats(format);

-- Verify row counts
SELECT 'teams'         AS tbl, COUNT(*) FROM teams
UNION ALL SELECT 'venues',      COUNT(*) FROM venues
UNION ALL SELECT 'players',     COUNT(*) FROM players
UNION ALL SELECT 'series',      COUNT(*) FROM series
UNION ALL SELECT 'matches',     COUNT(*) FROM matches
UNION ALL SELECT 'career_stats',COUNT(*) FROM career_stats
UNION ALL SELECT 'batting_stats',COUNT(*) FROM batting_stats
UNION ALL SELECT 'bowling_stats',COUNT(*) FROM bowling_stats
UNION ALL SELECT 'fielding_stats',COUNT(*) FROM fielding_stats
ORDER BY tbl;
