CREATE TABLE IF NOT EXISTS `ipl_matches_2008_2020` (
    `id` INT NOT NULL,
    `city` VARCHAR(32) NULL,
    `date` VARCHAR(16) NOT NULL,
    `player_of_match` VARCHAR(32) NULL,
    `venue` VARCHAR(80) NOT NULL,
    `neutral_venue` INT NOT NULL,
    `team1` VARCHAR(48) NOT NULL,
    `team2` VARCHAR(48) NOT NULL,
    `toss_winner` VARCHAR(48) NOT NULL,
    `toss_decision` VARCHAR(16) NOT NULL,
    `winner` VARCHAR(48) NULL,
    `result` VARCHAR(16) NULL,
    `result_margin` INT NULL,
    `eliminator` VARCHAR(16) NULL,
    `method` VARCHAR(16) NULL,
    `umpire1` VARCHAR(32) NOT NULL,
    `umpire2` VARCHAR(32) NOT NULL
);
SELECT COUNT(*) FROM  ipl_matches_2008_2020;
SElECT batter, SUM(batsman_run) AS 'runs' FROM IPL_Ball_by_Ball GROUP BY batter ORDER BY runs DESC LIMIT 5;
