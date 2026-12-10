--FootballTeam database
--Create Database
DROP DATABASE IF EXISTS FootballTeam;
GO
CREATE DATABASE FootballTeam;
GO

use FootballTeam;
go

--Drop Keys
--Foreign Keys
alter table ft_teams drop constraint if exists fk_ft_teams_cap;
alter table ft_teams drop constraint if exists fk_ft_teams_head_coach;
alter table ft_players drop constraint if exists fk_ft_players_team;
alter table ft_players drop constraint if exists fk_ft_players_draft_team;
alter table ft_coaches drop constraint if exists fk_ft_coaches_team;
alter table ft_games drop constraint if exists fk_ft_games_home_team;
alter table ft_games drop constraint if exists fk_ft_games_away_team;
alter table ft_injury_reports drop constraint if exists fk_ft_injury_reports_player;
alter table ft_statistics drop constraint if exists fk_ft_statistics_player;
alter table ft_statistics drop constraint if exists fk_ft_statistics_game;
alter table ft_team_seasons drop constraint if exists fk_ft_team_seasons_team;
alter table ft_team_seasons drop constraint if exists fk_ft_team_seasons_season;

--Check Constraints
alter table ft_league_salary_caps drop constraint if exists ck_ft_league_salary_caps_amount;
alter table ft_players drop constraint if exists ck_ft_players_age;
alter table ft_players drop constraint if exists ck_ft_players_pick_number;
alter table ft_players drop constraint if exists ck_ft_players_salary;
alter table ft_players drop constraint if exists ck_ft_players_contract_dates;
alter table ft_games drop constraint if exists ck_ft_games_different_teams;
alter table ft_injury_reports drop constraint if exists ck_ft_injury_reports_dates;

--Unique Keys
alter table ft_league_salary_caps drop constraint if exists uq_ft_league_salary_caps_year;
alter table ft_teams drop constraint if exists uq_ft_teams_name;
alter table ft_players drop constraint if exists uq_ft_players_draft_year_pick;
alter table ft_statistics drop constraint if exists uq_ft_statistics_player_game_stat;
alter table ft_seasons drop constraint if exists uq_ft_seasons_year;

--Primary Keys
alter table ft_league_salary_caps drop constraint if exists pk_ft_league_salary_caps;
alter table ft_teams drop constraint if exists pk_ft_teams;
alter table ft_players drop constraint if exists pk_ft_players;
alter table ft_coaches drop constraint if exists pk_ft_coaches;
alter table ft_games drop constraint if exists pk_ft_games;
alter table ft_injury_reports drop constraint if exists pk_ft_injury_reports;
alter table ft_statistics drop constraint if exists pk_ft_statistics;
alter table ft_seasons drop constraint if exists pk_ft_seasons;
alter table ft_team_seasons drop constraint if exists pk_ft_team_seasons;
go

--Drop Tables
drop table if exists ft_team_seasons;
drop table if exists ft_seasons;
drop table if exists ft_statistics;
drop table if exists ft_injury_reports;
drop table if exists ft_games;
drop table if exists ft_coaches;
drop table if exists ft_players;
drop table if exists ft_teams;
drop table if exists ft_league_salary_caps;
go

--Create Tables
--Create Tables
create table ft_league_salary_caps (
    cap_id int identity not null,
    cap_year int not null,
    cap_amount decimal(15,2) not null
);

create table ft_teams (
    team_id int identity not null,
    team_name varchar(100) not null,
    team_city varchar(100) not null,
    team_stadium varchar(150) not null,
    team_primary_owner varchar(100) not null,
    team_general_manager varchar(100) not null,
    team_head_coach_id int null,
    team_cap_id int not null
);

create table ft_players (
    player_id int identity not null,
    player_first_name varchar(50) not null,
    player_last_name varchar(50) not null,
    player_position varchar(50) not null,
    player_age int not null,
    player_weight decimal(5,1) null,
    player_height decimal(5,1) null,
    player_team_id int not null,
    player_draft_year int not null,
    player_pick_number int null,
    player_draft_team_id int null,
    player_salary decimal(15,2) not null,
    player_contract_sign_date date null,
    player_contract_expiration_date date not null
);

create table ft_coaches (
    coach_id int identity not null,
    coach_first_name varchar(50) not null,
    coach_last_name varchar(50) not null,
    coach_role varchar(50) not null,
    coach_team_id int null
);

create table ft_games (
    game_id int identity not null,
    game_date date not null,
    game_home_team_id int not null,
    game_away_team_id int not null,
    game_stadium varchar(150) not null
);

create table ft_injury_reports (
    injury_report_id int identity not null,
    injury_report_player_id int not null,
    injury_report_injury_date date not null,
    injury_report_return_date date null,
    injury_report_timeline varchar(100) null,
    injury_report_type varchar(100) not null
);

create table ft_statistics (
    stat_id int identity not null,
    stat_player_id int not null,
    stat_game_id int not null,
    stat_name varchar(50) not null,
    stat_total decimal(10,2) null,
    stat_games_played INT not null
);

create table ft_seasons (
    season_id int identity not null,
    season_year int not null
);

create table ft_team_seasons (
    team_season_team_id int not null,
    team_season_season_id int not null
);

go

--Primary Keys
alter table ft_league_salary_caps
    add constraint pk_ft_league_salary_caps primary key (cap_id);
alter table ft_teams
    add constraint pk_ft_teams primary key (team_id);
alter table ft_players
    add constraint pk_ft_players primary key (player_id);
alter table ft_coaches
    add constraint pk_ft_coaches primary key (coach_id);
alter table ft_games
    add constraint pk_ft_games primary key (game_id);
alter table ft_injury_reports
    add constraint pk_ft_injury_reports primary key (injury_report_id);
alter table ft_statistics
    add constraint pk_ft_statistics primary key (stat_id);
alter table ft_seasons
    add constraint pk_ft_seasons primary key (season_id);
alter table ft_team_seasons
    add constraint pk_ft_team_seasons primary key (team_season_team_id, team_season_season_id);

--Unique Keys
alter table ft_league_salary_caps
    add constraint uq_ft_league_salary_caps_year unique (cap_year);
alter table ft_teams
    add constraint uq_ft_teams_name unique (team_name);
alter table ft_players
    add constraint uq_ft_players_draft_year_pick unique (player_draft_year, player_pick_number);
alter table ft_statistics
    add constraint uq_ft_statistics_player_game_stat unique (stat_player_id, stat_game_id, stat_name);
alter table ft_seasons
    add constraint uq_ft_seasons_year unique (season_year);

--Check Constraints
alter table ft_league_salary_caps
    add constraint ck_ft_league_salary_caps_amount check (cap_amount > 0);
alter table ft_players
    add constraint ck_ft_players_age check (player_age > 0);
alter table ft_players
    add constraint ck_ft_players_pick_number check (player_pick_number > 0);
alter table ft_players
    add constraint ck_ft_players_salary check (player_salary >= 0);
alter table ft_players
    add constraint ck_ft_players_contract_dates check (player_contract_expiration_date > player_contract_sign_date);
alter table ft_games
    add constraint ck_ft_games_different_teams check (game_home_team_id <> game_away_team_id);
alter table ft_injury_reports
    add constraint ck_ft_injury_reports_dates check (injury_report_return_date is null or injury_report_return_date >= injury_report_injury_date);

--Foreign keys
alter table ft_teams
    add constraint fk_ft_teams_cap foreign key (team_cap_id)
        references ft_league_salary_caps (cap_id);
alter table ft_teams
    add constraint fk_ft_teams_head_coach foreign key (team_head_coach_id)
        references ft_coaches (coach_id);
alter table ft_players
    add constraint fk_ft_players_team foreign key (player_team_id)
        references ft_teams (team_id);
alter table ft_players
    add constraint fk_ft_players_draft_team foreign key (player_draft_team_id)
        references ft_teams (team_id);
alter table ft_coaches
    add constraint fk_ft_coaches_team foreign key (coach_team_id)
        references ft_teams (team_id);
alter table ft_games
    add constraint fk_ft_games_home_team foreign key (game_home_team_id)
        references ft_teams (team_id);
alter table ft_games
    add constraint fk_ft_games_away_team foreign key (game_away_team_id)
        references ft_teams (team_id);
alter table ft_injury_reports
    add constraint fk_ft_injury_reports_player foreign key (injury_report_player_id)
        references ft_players (player_id);
alter table ft_statistics
    add constraint fk_ft_statistics_player foreign key (stat_player_id)
        references ft_players (player_id);
alter table ft_statistics
    add constraint fk_ft_statistics_game foreign key (stat_game_id)
        references ft_games (game_id);
alter table ft_team_seasons
    add constraint fk_ft_team_seasons_team foreign key (team_season_team_id)
        references ft_teams (team_id);
alter table ft_team_seasons
    add constraint fk_ft_team_seasons_season foreign key (team_season_season_id)
        references ft_seasons (season_id);
go


-- Insert Data
insert into ft_league_salary_caps values (2024, 255400000.00);
insert into ft_league_salary_caps values (2025, 279200000.00);
insert into ft_league_salary_caps values (2026, 295000000.00);

insert into ft_seasons values (2024);
insert into ft_seasons values (2025);
insert into ft_seasons values (2026);

insert into ft_teams values ('Bills', 'Buffalo', 'Highmark Stadium', 'Terry Pegula', 'Mark Dobson', null, 3);
insert into ft_teams values ('Cowboys', 'Dallas', 'AT&T Stadium', 'Jerry Jones', 'Jerry Jones', null, 3);
insert into ft_teams values ('Commanders', 'Washington', 'Northwest Stadium', 'Josh Harris', 'Adam Peters', null, 3);
insert into ft_teams values ('Steelers', 'Pittsburgh', 'Acrisure Stadium', 'Art Rooney II', 'Omar Khan', null, 3);

insert into ft_coaches values ('Joe', 'Brady', 'Head Coach', 1);
insert into ft_coaches values ('Mike', 'McCarthy', 'Head Coach', 2);
insert into ft_coaches values ('Dan', 'Quinn', 'Head Coach', 3);
insert into ft_coaches values ('Brian', 'Schottenheimer', 'Head Coach', 4);
insert into ft_coaches values ('Pete', 'Carmichael', 'Offensive Coordinator', 1);
insert into ft_coaches values ('Patrick', 'Graham', 'Defensive Coordinator', 2);
insert into ft_coaches values ('David', 'Blough', 'Offensive Coordinator', 3);
insert into ft_coaches values ('Chuck', 'Pagano', 'Head Coach', NULL);

update ft_teams set team_head_coach_id = 1 where team_id = 1;
update ft_teams set team_head_coach_id = 2 where team_id = 2;
update ft_teams set team_head_coach_id = 3 where team_id = 3;
update ft_teams set team_head_coach_id = 4 where team_id = 4;

-- Bills (1)
insert into ft_players values ('Josh', 'Allen', 'Quarterback', 30, 237.0, 77.0, 1, 2018, 7, 1, 43000000.00, '2021-08-09', '2028-03-15');
insert into ft_players values ('James', 'Cook', 'Running Back', 27, 190.0, 71.0, 1, 2022, 63, 1, 12000000.00, '2025-08-01', '2029-03-15');
insert into ft_players values ('Dalton', 'Kincaid', 'Tight End', 27, 240.0, 75.0, 1, 2023, 25, 1, 3500000.00, '2023-07-14', '2028-03-15');
insert into ft_players values ('Greg', 'Rousseau', 'Defensive End', 27, 266.0, 78.0, 1, 2021, 30, 1, 20000000.00, '2025-09-01', '2029-03-15');

-- Steelers (2)
insert into ft_players values ('T.J.', 'Watt', 'Linebacker', 32, 252.0, 76.0, 2, 2017, 30, 2, 41000000.00, '2025-07-01', '2028-03-15');
insert into ft_players values ('Cameron', 'Heyward', 'Defensive Tackle', 37, 295.0, 77.0, 2, 2011, 31, 2, 16000000.00, '2024-07-01', '2027-03-15');
insert into ft_players values ('Alex', 'Highsmith', 'Linebacker', 29, 242.0, 76.0, 2, 2020, 102, 2, 17000000.00, '2024-10-01', '2029-03-15');
insert into ft_players values ('Keeanu', 'Benton', 'Defensive Tackle', 25, 309.0, 76.0, 2, 2023, 49, 2, 2000000.00, '2023-07-01', '2027-03-15');

-- Commanders (3)
insert into ft_players values ('Jayden', 'Daniels', 'Quarterback', 25, 210.0, 76.0, 3, 2024, 2, 3, 9440000.00, '2024-07-01', '2028-03-15');
insert into ft_players values ('Terry', 'McLaurin', 'Wide Receiver', 31, 210.0, 72.0, 3, 2019, 76, 3, 32000000.00, '2025-08-27', '2029-03-15');
insert into ft_players values ('Luke', 'McCaffrey', 'Wide Receiver', 25, 198.0, 74.0, 3, 2024, 100, 3, 1250000.00, '2024-07-01', '2028-03-15');
insert into ft_players values ('Tress', 'Way', 'Punter', 36, 192.0, 73.0, 3, 2010, null, null, 2000000.00, '2026-07-01', '2027-03-15');

-- Cowboys (4)
insert into ft_players values ('Dak', 'Prescott', 'Quarterback', 33, 238.0, 74.0, 4, 2016, 135, 4, 60000000.00, '2024-09-07', '2029-03-15');
insert into ft_players values ('CeeDee', 'Lamb', 'Wide Receiver', 27, 198.0, 74.0, 4, 2020, 17, 4, 34000000.00, '2024-09-05', '2029-03-15');
insert into ft_players values ('George', 'Pickens', 'Wide Receiver', 25, 200.0, 75.0, 4, 2022, 52, 2, 27200000.00, '2026-03-03', '2027-03-10');
insert into ft_players values ('Tyler', 'Smith', 'Offensive Tackle', 25, 324.0, 77.0, 4, 2022, 24, 4, 24000000.00, '2025-09-01', '2030-03-15');

-- Real home stadiums: Bills (1), Steelers (2), Commanders (3), Cowboys (4)
insert into ft_games values ('2026-09-13', 1, 2, 'Highmark Stadium');
insert into ft_games values ('2026-09-13', 3, 4, 'Northwest Stadium');
insert into ft_games values ('2026-09-20', 2, 3, 'Acrisure Stadium');
insert into ft_games values ('2026-09-20', 4, 1, 'AT&T Stadium');

insert into ft_injury_reports values (2, '2026-09-20', '2026-10-18', '4 weeks', 'Broken Wrist');
insert into ft_injury_reports values (6, '2026-09-13', null, 'Season', 'Torn ACL');
insert into ft_injury_reports values (4, '2026-09-20', '2026-10-04', '2 weeks', 'Ankle Sprain');

--Game 1: Bills vs Steelers
insert into ft_statistics values (1, 1, 'Passing Yards', 287.00, 1); -- Josh Allen
insert into ft_statistics values (1, 1, 'Touchdowns', 2.00, 1); -- Josh Allen
insert into ft_statistics values (2, 1, 'Rushing Yards', 94.00, 1); -- James Cook
insert into ft_statistics values (5, 1, 'Sacks', 2.00, 1); -- T.J. Watt
insert into ft_statistics values (6, 1, 'Tackles', 5.00, 1); -- Cameron Heyward

--Game 2: Commanders vs Cowboys
insert into ft_statistics values (9, 2, 'Passing Yards', 265.00, 1); -- Jayden Daniels
insert into ft_statistics values (10, 2, 'Receiving Yards', 108.00, 1);-- Terry McLaurin
insert into ft_statistics values (13, 2, 'Passing Yards', 301.00, 1); -- Dak Prescott
insert into ft_statistics values (14, 2, 'Receiving Yards', 124.00, 1);-- CeeDee Lamb
insert into ft_statistics values (14, 2, 'Touchdowns', 1.00, 1); -- CeeDee Lamb
--Game 3: Steelers vs Commanders
insert into ft_statistics values (7, 3, 'Sacks', 1.50, 1); -- Alex Highsmith
insert into ft_statistics values (8, 3, 'Tackles', 4, 1); -- Keeanu Benton
insert into ft_statistics values (9, 3, 'Rushing Yards', 41, 1); -- Jayden Daniels

--Game 4: Cowboys vs Bills
insert into ft_statistics values (14, 4, 'Receiving Yards', 96, 1); -- CeeDee Lamb 
insert into ft_statistics values (4, 4, 'Sacks', 1, 1); -- Greg Rousseau
insert into ft_statistics values (1, 4, 'Rushing Yards', 44, 1); -- Josh Allen
insert into ft_statistics values (15, 2, 'Touchdowns', 3.00, 1); -- George Pickens

-- team seasons: no changes needed
insert into ft_team_seasons values (1, 2);
insert into ft_team_seasons values (2, 2);
insert into ft_team_seasons values (3, 2);
insert into ft_team_seasons values (4, 2);
insert into ft_team_seasons values (1, 3);
insert into ft_team_seasons values (2, 3);
insert into ft_team_seasons values (3, 3);
insert into ft_team_seasons values (4, 3);
go

select * from ft_coaches
select * from ft_players
select * from ft_injury_reports
