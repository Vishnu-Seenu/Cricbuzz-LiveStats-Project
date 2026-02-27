import requests
import streamlit as st
import os

BASE_URL = "https://cricbuzz-cricket.p.rapidapi.com"

DEFAULT_API_KEY = "a958600c89msh2a8c6e7d121682dp14711ejsn2bbc4ce6bead"

def get_headers():
    try:
        api_key = st.secrets.get("RAPIDAPI_KEY", os.getenv("RAPIDAPI_KEY", DEFAULT_API_KEY))
    except Exception:
        api_key = os.getenv("RAPIDAPI_KEY", DEFAULT_API_KEY)
    return {
        "X-RapidAPI-Key": api_key,
        "X-RapidAPI-Host": "cricbuzz-cricket.p.rapidapi.com"
    }

def api_get(endpoint, params=None):
    """Generic GET request to Cricbuzz API."""
    try:
        url = f"{BASE_URL}/{endpoint}"
        response = requests.get(url, headers=get_headers(), params=params, timeout=10)
        response.raise_for_status()
        return response.json()
    except requests.exceptions.Timeout:
        st.warning("API request timed out. Please try again.")
        return None
    except requests.exceptions.HTTPError as e:
        if e.response.status_code == 403:
            st.error("Invalid API key. Please check your RapidAPI key in secrets.")
        else:
            st.error(f"API Error: {e}")
        return None
    except Exception as e:
        st.error(f"API Error: {e}")
        return None

def get_live_matches():
    """Get live matches."""
    data = api_get("matches/v1/live")
    if data and "typeMatches" in data:
        matches = []
        for type_match in data["typeMatches"]:
            series_list = type_match.get("seriesMatches", [])
            for series in series_list:
                series_matches = series.get("seriesAdWrapper", {})
                for match in series_matches.get("matches", []):
                    matches.append(match.get("matchInfo", {}))
        return matches
    return []

def get_recent_matches():
    """Get recent matches."""
    data = api_get("matches/v1/recent")
    if data and "typeMatches" in data:
        matches = []
        for type_match in data["typeMatches"]:
            for series in type_match.get("seriesMatches", []):
                series_matches = series.get("seriesAdWrapper", {})
                for match in series_matches.get("matches", []):
                    matches.append(match.get("matchInfo", {}))
        return matches
    return []

def get_upcoming_matches():
    """Get upcoming matches."""
    data = api_get("matches/v1/upcoming")
    if data and "typeMatches" in data:
        matches = []
        for type_match in data["typeMatches"]:
            for series in type_match.get("seriesMatches", []):
                series_matches = series.get("seriesAdWrapper", {})
                for match in series_matches.get("matches", []):
                    matches.append(match.get("matchInfo", {}))
        return matches
    return []

def get_match_scorecard(match_id):
    """Get scorecard for a specific match."""
    return api_get(f"mcenter/v1/{match_id}/hscard")

def get_top_batting_stats(format_type="ODI"):
    """Get top batting statistics."""
    format_map = {"ODI": "odi", "Test": "test", "T20I": "t20i"}
    fmt = format_map.get(format_type, "odi")
    return api_get(f"stats/v1/rankings/batsmen?formatType={fmt}")

def get_top_bowling_stats(format_type="ODI"):
    """Get top bowling statistics."""
    format_map = {"ODI": "odi", "Test": "test", "T20I": "t20i"}
    fmt = format_map.get(format_type, "odi")
    return api_get(f"stats/v1/rankings/bowlers?formatType={fmt}")

def get_player_info(player_id):
    """Get player info."""
    return api_get(f"profiles/v1/{player_id}")

def search_player(name):
    """Search for players by name."""
    data = api_get(f"players/v1/search", params={"plrN": name})
    if data and "player" in data:
        return data["player"]
    return []

def get_player_stats(player_id):
    """Get full player profile/info."""
    data = api_get(f"profiles/v1/{player_id}")
    if not data:
        return None
    info = data.get("playerInfo", {})
    bio  = data.get("Bio", {})
    result = {}
    result["id"]           = player_id
    result["name"]         = info.get("name") or bio.get("name")
    result["nickName"]     = info.get("nickName") or bio.get("nickName")
    result["role"]         = info.get("role") or bio.get("role")
    result["bat"]          = info.get("bat") or bio.get("bat")
    result["bowl"]         = info.get("bowl") or bio.get("bowl")
    result["intlTeam"]     = info.get("intlTeam") or bio.get("intlTeam")
    result["DoB"]          = info.get("DoB") or bio.get("DoB")
    result["birthPlace"]   = info.get("birthPlace") or bio.get("birthPlace")
    result["height"]       = info.get("height") or bio.get("height")
    teams_raw = info.get("teams") or bio.get("teams") or ""
    if isinstance(teams_raw, str):
        result["teams"] = [t.strip() for t in teams_raw.split(",") if t.strip()]
    else:
        result["teams"] = teams_raw
    return result

def get_player_batting(player_id):
    """Get player batting stats."""
    data = api_get(f"stats/v1/player/{player_id}/batting")
    if not data:
        return None
    # Return headers + values directly
    return data

def get_player_bowling(player_id):
    """Get player bowling stats."""
    data = api_get(f"stats/v1/player/{player_id}/bowling")
    if not data:
        return None
    return data
