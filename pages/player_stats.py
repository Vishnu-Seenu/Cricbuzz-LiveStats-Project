import streamlit as st
import pandas as pd
import requests
import json

Player_search  = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/search"
Player_status  = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/{player_id}"
Player_batting = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/{player_id}/batting"
Player_bowling = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/{player_id}/bowling"

def _get_headers():
    try:
        import os
        api_key = st.secrets.get("RAPIDAPI_KEY", os.getenv("RAPIDAPI_KEY", ""))
    except Exception:
        api_key = ""
    return {
        "x-rapidapi-key": api_key,
        "x-rapidapi-host": "cricbuzz-cricket.p.rapidapi.com"
    }

def search_player(name: str):
    try:
        r = requests.get(Player_search, headers=_get_headers(), params={"plrN": name}, timeout=10)
        r.raise_for_status()
        return r.json().get("player", [])
    except Exception as e:
        st.error(f"API Error (search): {e}")
    return []

def get_player_stats(player_id):
    try:
        r = requests.get(Player_status.format(player_id=player_id), headers=_get_headers(), timeout=10)
        r.raise_for_status()
        return r.json()
    except Exception as e:
        st.error(f"API Error (stats): {e}")
    return None

def get_player_batting(player_id):
    try:
        r = requests.get(Player_batting.format(player_id=player_id), headers=_get_headers(), timeout=10)
        r.raise_for_status()
        return r.json()
    except Exception as e:
        st.error(f"API Error (batting): {e}")
    return None

def get_player_bowling(player_id):
    try:
        r = requests.get(Player_bowling.format(player_id=player_id), headers=_get_headers(), timeout=10)
        r.raise_for_status()
        return json.loads(r.text)
    except json.JSONDecodeError as e:
        st.error(f"JSON Decode Error: {e}")
    except Exception as e:
        st.error(f"API Error (bowling): {e}")
    return None


def show():
    st.title("🧑‍💼 Cricket Player Statistics")

    if "player_list" not in st.session_state:
        st.session_state.player_list = []
    if "player_options" not in st.session_state:
        st.session_state.player_options = {}
    if "player_dropdown" not in st.session_state:
        st.session_state.player_dropdown = None

    with st.form("search_form"):
        pname = st.text_input("Enter player name:", placeholder="e.g., MS Dhoni")
        submitted = st.form_submit_button("🔍 Search")

    if submitted and pname.strip():
        results = search_player(pname)
        if results:
            st.session_state.player_list = results
            st.session_state.player_options = {
                f"{p.get('name')} ({p.get('teamName', 'Unknown')})": p.get("id") for p in results
            }
            st.session_state.player_dropdown = list(st.session_state.player_options.keys())[0]
        else:
            st.warning("No players found.")

    if st.session_state.player_list:
        st.subheader("Search Results:")

        selected_player = st.selectbox(
            "Select a Player",
            list(st.session_state.player_options.keys()),
            key="player_dropdown"
        )

        player_id = st.session_state.player_options.get(selected_player)

        if player_id:
            stats = get_player_stats(player_id)

            if stats and isinstance(stats, dict):
                st.markdown(f"## 📊 {stats.get('name', 'Player')} - Player Profile")
                st.markdown(f"### {stats.get('name', 'N/A')}")
                st.markdown(f"**Nickname:** {stats.get('nickName', 'N/A')}")
                st.write("---")

                tab1, tab2, tab3 = st.tabs(["👤 Profile", "🏏 Batting Stats", "🎯 Bowling Stats"])

                # ── Profile Tab ──────────────────────────────────────────────
                with tab1:
                    col1, col2, col3 = st.columns(3)

                    with col1:
                        st.markdown("### 🏏 Cricket Details")
                        st.write(f"**Id:** {stats.get('id')}")
                        st.write(f"**Role:** {stats.get('role')}")
                        st.write(f"**Batting:** {stats.get('bat') or stats.get('battingStyle') or 'N/A'}")
                        st.write(f"**Bowling:** {stats.get('bowl') or stats.get('bowlingStyle') or 'N/A'}")
                        st.write(f"**Team:** {stats.get('intlTeam') or stats.get('teamName') or 'N/A'}")

                    with col2:
                        st.markdown("### 📌 Personal Details")
                        dob = stats.get('DoB') or stats.get('dob') or stats.get('birthDate')
                        st.write(f"**DOB:** {dob or 'N/A'}")
                        st.write(f"**Birth Place:** {stats.get('birthPlace') or stats.get('birthplace') or 'N/A'}")
                        st.write(f"**Height:** {stats.get('height') or 'N/A'}")

                    with col3:
                        st.markdown("### 🏆 Teams Played For")
                        teams = stats.get("teams") or stats.get("teamList") or []
                        if isinstance(teams, list):
                            for t in teams:
                                st.write(f"• {t}")
                        elif isinstance(teams, str):
                            for t in teams.split(","):
                                st.write(f"• {t.strip()}")
                        else:
                            st.write("N/A")

                # ── Batting Tab ──────────────────────────────────────────────
                with tab2:
                    st.subheader("🏏 Batting Career Statistics")
                    batting_json = get_player_batting(player_id)

                    if batting_json and isinstance(batting_json, dict) and "headers" in batting_json and "values" in batting_json:
                        headers_list = batting_json["headers"]
                        rows = batting_json["values"]
                        formats = headers_list[1:]

                        stats_map = {}
                        for row in rows:
                            vals = row.get("values", [])
                            if not vals:
                                continue
                            stat_name = vals[0]
                            stat_values = vals[1:]
                            stats_map[stat_name] = stat_values

                        df = pd.DataFrame.from_dict(stats_map, orient="index", columns=formats)
                        st.markdown("### 📋 Career Overview")
                        st.dataframe(df, width="stretch")
                    else:
                        st.warning("No batting statistics available for this player.")

                # ── Bowling Tab ──────────────────────────────────────────────
                with tab3:
                    st.subheader("🎯 Bowling Career Statistics")
                    bowl = get_player_bowling(player_id)

                    if bowl is None:
                        st.info("Unable to fetch bowling data.")
                    elif not isinstance(bowl, dict):
                        st.info("This player does not have bowling statistics.")
                    elif "headers" not in bowl or "values" not in bowl:
                        st.info("This player does not have bowling statistics.")
                    else:
                        try:
                            api_headers = bowl["headers"]
                            rows = bowl["values"]
                            format_headers = [h for h in api_headers if h != "ROWHEADER"]

                            stats_map = {}
                            for row in rows:
                                if isinstance(row, dict) and "values" in row:
                                    vals = row["values"]
                                elif isinstance(row, list):
                                    vals = row
                                else:
                                    continue

                                if not vals or len(vals) < 2:
                                    continue

                                stat_name = str(vals[0])
                                stat_values = vals[1:]

                                if len(stat_values) < len(format_headers):
                                    stat_values = stat_values + ['0'] * (len(format_headers) - len(stat_values))
                                else:
                                    stat_values = stat_values[:len(format_headers)]

                                stats_map[stat_name] = stat_values

                            if stats_map:
                                df_bowling = pd.DataFrame.from_dict(
                                    stats_map, orient="index", columns=format_headers
                                )
                                st.markdown("### 📋 Bowling Overview")
                                st.dataframe(df_bowling, width="stretch")
                            else:
                                st.info("No bowling statistics data available.")

                        except Exception as e:
                            st.error(f"Error processing bowling data: {str(e)}")
            else:
                st.error("No stats found for this player.")
        else:
            st.error("Selected player ID not found in options.")
    else:
        st.info("Search for a player to see results here.")
