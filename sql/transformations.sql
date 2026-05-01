-- =============================================================
-- IPL ETL Project — SQL Transformations
-- Author : Mirthinty Lohit Aditya
-- DB     : SQLite (ipl_etl.db)
-- Dataset: ipl_matches.csv (2020–2023, 116 matches)
-- Concepts: GROUP BY, aggregations, JOIN, subqueries
-- =============================================================


-- ── 1. TOTAL WINS PER TEAM (all seasons) ─────────────────────
-- Simple aggregation to count how many matches each team won
SELECT
    winner                     AS team,
    COUNT(*)                   AS total_wins
FROM matches
GROUP BY winner
ORDER BY total_wins DESC;


-- ── 2. SEASON-WISE WINS PER TEAM ─────────────────────────────
-- Breaks down wins by season — useful for trend analysis
SELECT
    season,
    winner                     AS team,
    COUNT(*)                   AS wins
FROM matches
GROUP BY season, winner
ORDER BY season, wins DESC;


-- ── 3. AVERAGE FIRST INNINGS SCORE BY TEAM ───────────────────
-- Which teams score the most when batting first?
SELECT
    first_batting_team         AS team,
    ROUND(AVG(first_innings_score), 2)  AS avg_first_innings_score,
    COUNT(*)                            AS innings_played
FROM matches
GROUP BY first_batting_team
ORDER BY avg_first_innings_score DESC;


-- ── 4. TOSS ADVANTAGE ANALYSIS ───────────────────────────────
-- How often does winning the toss lead to winning the match?
SELECT
    COUNT(*)                                         AS total_matches,
    SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_winner_won,
    ROUND(
        100.0 * SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) / COUNT(*),
        2
    )                                                AS toss_win_pct
FROM matches;


-- ── 5. TOSS DECISION PREFERENCE PER TEAM ─────────────────────
SELECT
    toss_winner                AS team,
    toss_decision,
    COUNT(*)                   AS times_chosen
FROM matches
GROUP BY toss_winner, toss_decision
ORDER BY team, times_chosen DESC;


-- ── 6. TOP PLAYER OF THE MATCH WINNERS ───────────────────────
-- Players with the most Player of the Match awards
SELECT
    player_of_match            AS player,
    COUNT(*)                   AS pom_awards
FROM matches
GROUP BY player_of_match
ORDER BY pom_awards DESC
LIMIT 10;


-- ── 7. HEAD-TO-HEAD: JOIN to get both team names clearly ──────
-- Self-join style: for each match show team1 wins vs team2 wins
-- between MI and CSK
SELECT
    m.match_id,
    m.season,
    m.team1,
    m.team2,
    m.winner,
    m.first_innings_score,
    m.second_innings_score
FROM matches m
WHERE
    (m.team1 = 'Mumbai Indians'    AND m.team2 = 'Chennai Super Kings')
    OR
    (m.team1 = 'Chennai Super Kings' AND m.team2 = 'Mumbai Indians')
ORDER BY m.season;


-- ── 8. TEAMS THAT WON BATTING SECOND (CHASING) ───────────────
-- Subquery: fetch matches where second batting team won,
-- then aggregate wins per team
SELECT
    team,
    COUNT(*) AS chase_wins
FROM (
    SELECT second_batting_team AS team
    FROM matches
    WHERE winner = second_batting_team
) AS chasers
GROUP BY team
ORDER BY chase_wins DESC;


-- ── 9. MATCHES WHERE WINNER SCORED BELOW AVERAGE ─────────────
-- Subquery: find the average winning score, then filter matches
-- where the winner scored below that average (low-scoring wins)
SELECT
    match_id,
    season,
    winner,
    first_innings_score,
    second_innings_score,
    CASE
        WHEN winner = first_batting_team  THEN first_innings_score
        ELSE second_innings_score
    END AS winning_score
FROM matches
WHERE
    CASE
        WHEN winner = first_batting_team  THEN first_innings_score
        ELSE second_innings_score
    END
    <
    (
        SELECT AVG(
            CASE
                WHEN winner = first_batting_team THEN first_innings_score
                ELSE second_innings_score
            END
        )
        FROM matches
    )
ORDER BY winning_score ASC
LIMIT 15;


-- ── 10. VENUE-WISE AVERAGE SCORES ────────────────────────────
-- Which venues produce high-scoring games?
SELECT
    venue,
    ROUND(AVG(first_innings_score), 1)  AS avg_first_innings,
    ROUND(AVG(second_innings_score), 1) AS avg_second_innings,
    COUNT(*)                            AS matches_played
FROM matches
GROUP BY venue
ORDER BY avg_first_innings DESC;
