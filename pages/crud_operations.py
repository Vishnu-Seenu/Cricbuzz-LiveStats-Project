import streamlit as st
import pandas as pd
from utils.db_connection import execute_query, execute_write


def get_all_players():
    rows = execute_query("SELECT * FROM indians_players_list ORDER BY id")
    return pd.DataFrame(rows) if rows else pd.DataFrame()


def show():
    st.title("🛠 CRUD Operations — Indians Players List")
    st.caption("Add, view, update and delete Indian cricket players.")

    df = get_all_players()

    # ── Stats ─────────────────────────────────────────────────────────────────
    c1, c2, c3 = st.columns(3)
    c1.metric("Total Players", len(df))
    if not df.empty:
        c2.metric("Batsmen", len(df[df["role"].str.contains("Bat", case=False, na=False)]))
        c3.metric("Bowlers", len(df[df["role"].str.contains("Bowl", case=False, na=False)]))

    st.divider()

    # ── CRUD Tabs ─────────────────────────────────────────────────────────────
    tab1, tab2, tab3, tab4 = st.tabs(["📋 View All", "➕ Add Player", "✏️ Update Player", "🗑 Delete Player"])

    # ── VIEW ──────────────────────────────────────────────────────────────────
    with tab1:
        st.subheader("📋 All Indian Players")

        if df.empty:
            st.info("No players found. Add some using the ➕ Add Player tab.")
        else:
            # Search filter
            search = st.text_input("🔍 Filter by name", placeholder="e.g. Virat")
            filtered = df[df["name"].str.contains(search, case=False, na=False)] if search else df
            st.dataframe(filtered, width="stretch", hide_index=True)
            st.download_button("⬇ Export CSV", filtered.to_csv(index=False), "indians_players.csv", "text/csv")

    # ── CREATE ────────────────────────────────────────────────────────────────
    with tab2:
        st.subheader("➕ Add New Player")

        with st.form("add_player", clear_on_submit=True):
            c1, c2 = st.columns(2)
            pid          = c1.number_input("Player ID", min_value=1, step=1)
            name         = c2.text_input("Full Name *", placeholder="e.g. Virat Kohli")
            role         = c1.selectbox("Role", ["Batsman", "Bowler", "Batting Allrounder", "Bowling Allrounder", "WicketKeeper Batsman"])
            batting_style = c2.selectbox("Batting Style", ["Right Handed Bat", "Left Handed Bat"])
            bowling_style = c1.text_input("Bowling Style", placeholder="e.g. Right-arm medium")

            submitted = st.form_submit_button("✅ Add Player", type="primary")

        if submitted:
            if not name.strip():
                st.error("Player name is required.")
            else:
                result = execute_write(
                    """INSERT INTO indians_players_list (id, name, role, batting_style, bowling_style)
                       VALUES (%s, %s, %s, %s, %s)
                       ON CONFLICT (id) DO NOTHING""",
                    (int(pid), name.strip(), role, batting_style, bowling_style or None)
                )
                if result is not None:
                    st.success(f"✅ '{name}' added successfully!")
                    st.rerun()

    # ── UPDATE ────────────────────────────────────────────────────────────────
    with tab3:
        st.subheader("✏️ Update Player")

        if df.empty:
            st.info("No players to update.")
        else:
            options = {f"[{r['id']}] {r['name']}": r['id'] for _, r in df.iterrows()}
            selected = st.selectbox("Select player to update", list(options.keys()))
            pid = options[selected]

            row = execute_query("SELECT * FROM indians_players_list WHERE id = %s", (pid,))
            if row:
                row = row[0]
                with st.form("update_player"):
                    c1, c2 = st.columns(2)
                    name         = c1.text_input("Full Name", row.get("name", ""))
                    role_opts    = ["Batsman", "Bowler", "Batting Allrounder", "Bowling Allrounder", "WicketKeeper Batsman"]
                    cur_role     = row.get("role", "Batsman")
                    role         = c2.selectbox("Role", role_opts, index=role_opts.index(cur_role) if cur_role in role_opts else 0)
                    bat_opts     = ["Right Handed Bat", "Left Handed Bat"]
                    cur_bat      = row.get("batting_style", "Right Handed Bat")
                    batting_style = c1.selectbox("Batting Style", bat_opts, index=bat_opts.index(cur_bat) if cur_bat in bat_opts else 0)
                    bowling_style = c2.text_input("Bowling Style", row.get("bowling_style", "") or "")

                    submitted = st.form_submit_button("✅ Update Player", type="primary")

                if submitted:
                    result = execute_write(
                        """UPDATE indians_players_list
                           SET name=%s, role=%s, batting_style=%s, bowling_style=%s
                           WHERE id=%s""",
                        (name.strip(), role, batting_style, bowling_style or None, pid)
                    )
                    if result is not None:
                        st.success(f"✅ '{name}' updated successfully!")
                        st.rerun()

    # ── DELETE ────────────────────────────────────────────────────────────────
    with tab4:
        st.subheader("🗑 Delete Player")
        st.warning("⚠️ This action is permanent and cannot be undone.")

        if df.empty:
            st.info("No players to delete.")
        else:
            options = {f"[{r['id']}] {r['name']}": r['id'] for _, r in df.iterrows()}
            selected = st.selectbox("Select player to delete", list(options.keys()), key="del_select")

            col1, col2 = st.columns([1, 4])
            with col1:
                if st.button("🗑 Delete", type="primary"):
                    pid = options[selected]
                    result = execute_write(
                        "DELETE FROM indians_players_list WHERE id = %s", (pid,)
                    )
                    if result is not None:
                        st.success(f"✅ Player deleted successfully!")
                        st.rerun()
