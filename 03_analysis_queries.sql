-- 1. Total matches played in our data
SELECT COUNT(*) AS total_matches FROM matches;

-- 2. Number of matches won by each cricket team
SELECT winner, COUNT(*) AS total_wins 
FROM matches 
WHERE winner IS NOT NULL
GROUP BY winner;

-- 3. Top players who won 'Player of the Match'
SELECT player_of_match, COUNT(*) AS total_awards 
FROM matches 
GROUP BY player_of_match 
ORDER BY total_awards DESC;
