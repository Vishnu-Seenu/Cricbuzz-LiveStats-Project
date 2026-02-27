"""
All 25 SQL Practice Queries — mapped to your actual database tables
"""

QUERIES = {
    # ─── BEGINNER (1–8) ───────────────────────────────────────────────────────
    "Q1 - India Players": {
        "level": "Beginner",
        "description": "All Indian players with their roles and batting/bowling styles.",
        "sql": """
SELECT name, role, batting_style, bowling_style
FROM indians_players_list
ORDER BY name;
"""
    },
    "Q2 - Recent Matches": {
        "level": "Beginner",
        "description": "Most recent matches with series, teams, venue and status.",
        "sql": """
SELECT match_desc, team1, team2, venue, match_format, start_date, status
FROM recents_matches
ORDER BY start_date DESC;
"""
    },
    "Q3 - Top 10 ODI Run Scorers": {
        "level": "Beginner",
        "description": "Top 10 highest run scorers in ODI cricket.",
        "sql": """
SELECT player_name, runs, average, centuries
FROM "Top 10 odi scorers"
ORDER BY runs DESC
LIMIT 10;
"""
    },
    "Q4 - Venues with 20k+ Capacity": {
        "level": "Beginner",
        "description": "Cricket venues with capacity over 20,000.",
        "sql": """
SELECT venue_name, city, country, capacity
FROM "Venues with 20k Cap"
ORDER BY capacity DESC;
"""
    },
    "Q5 - Teams with Most Wins": {
        "level": "Beginner",
        "description": "Total wins per team, ordered by most wins.",
        "sql": """
SELECT team_name, num_of_wins
FROM "teams with wins"
ORDER BY num_of_wins DESC;
"""
    },
    "Q6 - Players by Role Count": {
        "level": "Beginner",
        "description": "Count of players in each category: batsman, bowler, all-rounder, wicket-keeper.",
        "sql": """
SELECT batsman, bowler, all_rounder, wicket_keeper
FROM "category count";
"""
    },
    "Q7 - Most Runs by Format": {
        "level": "Beginner",
        "description": "Top run scorer in each format — ODI, T20, and Test.",
        "sql": """
SELECT odi, t20, test
FROM "most runs";
"""
    },
    "Q8 - 2024 Series Data": {
        "level": "Beginner",
        "description": "All cricket series from 2024 with host country and match details.",
        "sql": """
SELECT series_name, host_country, match_type, start_date, total_matches
FROM "2024 series data"
ORDER BY start_date;
"""
    },

    # ─── INTERMEDIATE (9–16) ──────────────────────────────────────────────────
    "Q9 - All-rounders (1k Runs + 50 Wickets)": {
        "level": "Intermediate",
        "description": "Players who scored 1000+ runs AND took 50+ wickets across formats.",
        "sql": """
SELECT player_name, format, total_runs, total_wickets
FROM "players with 1k runs and 50 wickets"
ORDER BY total_runs DESC;
"""
    },
    "Q10 - Last 20 Match Results": {
        "level": "Intermediate",
        "description": "Details of the last 20 completed matches including winner and margin.",
        "sql": """
SELECT match_desc, team1, team2, winning_team,
       victory_margin, victory_type, venue
FROM last_20_match_results;
"""
    },
    "Q11 - Cross-Format Batting Summary": {
        "level": "Intermediate",
        "description": "Runs scored by players across Test, ODI, and T20 formats with overall average.",
        "sql": """
SELECT player_name, test_runs, odi_runs, t20_runs, overall_batting_avg
FROM batting_summary
ORDER BY overall_batting_avg DESC;
"""
    },
    "Q12 - Home vs Away Team Performance": {
        "level": "Intermediate",
        "description": "International team win records at home vs away.",
        "sql": """
SELECT team_name, home_win, away_win
FROM "international team performance"
ORDER BY home_win DESC;
"""
    },
    "Q13 - Partnerships with 100+ Runs": {
        "level": "Intermediate",
        "description": "Batting partnerships that totalled 100 or more runs.",
        "sql": """
SELECT batsman_one_name, batsman_two_name, runs,
       innings, batting_team_name, match_id
FROM "partnership with 100+ runs"
ORDER BY runs DESC;
"""
    },
    "Q14 - Bowlers at Same Venue": {
        "level": "Intermediate",
        "description": "Bowler performance at specific venues — economy rate, wickets, and matches played.",
        "sql": """
SELECT bowler_name, venue_name, total_runs, total_overs,
       economy_rate, total_matches_played
FROM "bowlers in same venue"
ORDER BY economy_rate ASC;
"""
    },
    "Q15 - Close Match Performers": {
        "level": "Intermediate",
        "description": "Player performances in close matches, showing runs, balls and whether team won.",
        "sql": """
SELECT player_name, team_name, close_type, margin,
       runs, balls, team_won
FROM close_matches_all
ORDER BY runs DESC;
"""
    },
    "Q16 - Yearly Batting Trends": {
        "level": "Intermediate",
        "description": "Player batting performance year by year — runs, average and strike rate.",
        "sql": """
SELECT name, year, total_runs, avg_runs_per_match, avg_sr, matches
FROM player_yearly_batting
ORDER BY name, year;
"""
    },

    # ─── ADVANCED (17–25) ────────────────────────────────────────────────────
    "Q17 - Toss Impact Analysis": {
        "level": "Advanced",
        "description": "Does winning the toss help? Win percentage by toss decision (bat/field).",
        "sql": """
SELECT toss_winner, toss_decision, toss_status,
       match_winner, win_percent
FROM toss_impact_analysis
ORDER BY win_percent DESC;
"""
    },
    "Q18 - Most Economical Bowlers (All)": {
        "level": "Advanced",
        "description": "Most economical bowlers across all formats — economy rate calculated from runs and balls.",
        "sql": """
SELECT name, game_format, runs, balls, wickets,
       ROUND((runs::NUMERIC / NULLIF(balls, 0)) * 6, 2) AS economy_rate
FROM most_eco_bowlers
ORDER BY economy_rate ASC;
"""
    },
    "Q18b - Most Economical Indian Bowlers": {
        "level": "Advanced",
        "description": "Most economical Indian bowlers — economy rate calculated from runs and balls.",
        "sql": """
SELECT name, game_format, runs, balls, wickets,
       ROUND((runs::NUMERIC / NULLIF(balls, 0)) * 6, 2) AS economy_rate
FROM indian_most_eco_bowlers
ORDER BY economy_rate ASC;
"""
    },
    "Q19 - Batting Consistency (Std Deviation)": {
        "level": "Advanced",
        "description": "Most consistent batsmen by standard deviation of runs scored.",
        "sql": """
SELECT name, std_deviation
FROM player_match_batting
ORDER BY std_deviation ASC;
"""
    },
    "Q20 - Multi-Format Batting Stats": {
        "level": "Advanced",
        "description": "Batting statistics across all three formats — matches and runs per format with averages.",
        "sql": """
SELECT player, test_matches, odi_matches, t20_matches,
       test_runs, odi_runs, t20_runs,
       test_avg, odi_avg, t20_avg
FROM all_format_batt_stats
ORDER BY odi_runs DESC NULLS LAST;
"""
    },
    "Q21 - Player Points Table": {
        "level": "Advanced",
        "description": "Comprehensive player rankings with batting, bowling and fielding stats combined.",
        "sql": """
SELECT player_name, matches, runs, balls_faced,
       batting_avg, strike_rate, wickets,
       bowling_avg, economy, catches, stumpings, runouts
FROM player_points_table
ORDER BY runs DESC;
"""
    },
    "Q22 - CSK vs MI Head-to-Head": {
        "level": "Advanced",
        "description": "Head-to-head record between CSK and MI — wins, margins, and batting/bowling first analysis.",
        "sql": """
SELECT team, total_matches, wins, win_percentage,
       avg_runs_margin, avg_wkts_margin,
       wins_batting_first, wins_bowling_first
FROM csk_mi_h2h
ORDER BY wins DESC;
"""
    },
    "Q23 - CSK Recent Form Analysis": {
        "level": "Advanced",
        "description": "CSK batsmen recent form — average over last 5 and 10 innings with consistency score.",
        "sql": """
SELECT player_name, avg_last_5, avg_last_10,
       strike_rate_trend, fifties_last_10, consistency_score
FROM csk_batt_table
ORDER BY avg_last_5 DESC;
"""
    },
    "Q24 - Best Batting Partnerships": {
        "level": "Advanced",
        "description": "Top batting pairs ranked by average partnership runs and success rate.",
        "sql": """
SELECT player1_name, player2_name, total_partnerships,
       avg_runs, fifty_plus_partnerships,
       highest_partnership, success_rate_percent
FROM partnership_summary
ORDER BY avg_runs DESC;
"""
    },
    "Q25 - Career Phase Analysis": {
        "level": "Advanced",
        "description": "Player career trajectory — quarterly performance trends classified as ascending, stable or declining.",
        "sql": """
SELECT name, quarter, matches, avg_runs, avg_sr,
       perf_index, prev_perf, trend, career_phase
FROM career_phase
ORDER BY name, quarter;
"""
    },
}
