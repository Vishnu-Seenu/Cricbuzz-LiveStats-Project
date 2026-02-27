import streamlit as st
from utils.api_client import get_live_matches, get_recent_matches, get_upcoming_matches


def render_match_card(match):
    team1 = match.get("team1", {}).get("teamName", "TBD")
    team2 = match.get("team2", {}).get("teamName", "TBD")
    state  = match.get("state", "")
    status = match.get("status", "")
    venue  = match.get("venueInfo", {})
    venue_str = f"{venue.get('ground','')}, {venue.get('city','')}" if venue else ""
    desc   = match.get("matchDesc", "")
    series = match.get("seriesName", "")

    status_color = "🔴" if "live" in state.lower() else "🟡"

    with st.container(border=True):
        col1, col2, col3 = st.columns([3, 1, 3])
        with col1:
            st.markdown(f"### 🏏 {team1}")
        with col2:
            st.markdown("<h3 style='text-align:center'>VS</h3>", unsafe_allow_html=True)
        with col3:
            st.markdown(f"### 🏏 {team2}")

        st.caption(f"{status_color} {desc} | {series}")
        if venue_str:
            st.caption(f"📍 {venue_str}")
        if status:
            st.info(status)


def show():
    st.title("⚡ Live Match Centre")

    # ── Refresh button ────────────────────────────────────────────────────────
    col1, col2 = st.columns([1, 6])
    with col1:
        refresh = st.button("🔄 Refresh", type="primary")
    with col2:
        st.caption("Click Refresh to fetch the latest match data from Cricbuzz.")

    # Use session state to cache data until refresh is clicked
    if refresh or "live_matches_data" not in st.session_state:
        with st.spinner("Fetching latest data..."):
            st.session_state.live_matches_data   = get_live_matches()
            st.session_state.recent_matches_data = get_recent_matches()
            st.session_state.upcoming_matches_data = get_upcoming_matches()
        st.success("✅ Data refreshed!")

    tab1, tab2, tab3 = st.tabs(["🔴 Live", "✅ Recent", "📅 Upcoming"])

    with tab1:
        st.subheader("Live Matches")
        matches = st.session_state.get("live_matches_data", [])
        if not matches:
            st.info("No live matches right now. Check back during match hours!")
        else:
            for m in matches:
                render_match_card(m)

    with tab2:
        st.subheader("Recent Matches")
        matches = st.session_state.get("recent_matches_data", [])
        if not matches:
            st.info("No recent matches data available.")
        else:
            for m in matches[:20]:
                render_match_card(m)

    with tab3:
        st.subheader("Upcoming Matches")
        matches = st.session_state.get("upcoming_matches_data", [])
        if not matches:
            st.info("No upcoming matches found.")
        else:
            for m in matches[:20]:
                render_match_card(m)
