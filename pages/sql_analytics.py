import streamlit as st
import pandas as pd
from utils.db_connection import execute_query
from utils.sql_queries import QUERIES


def show():
    st.title("🔍 SQL Analytics — 25 Practice Queries")

    # ── Dropdown to select query ──────────────────────────────────────────────
    query_names = list(QUERIES.keys())
    selected = st.selectbox("Select a Query", query_names)

    info = QUERIES[selected]

    level_icon = {"Beginner": "🟢", "Intermediate": "🟡", "Advanced": "🔴"}.get(info["level"], "⚪")

    st.markdown(f"**{level_icon} {info['level']}** — {info['description']}")
    st.code(info["sql"].strip(), language="sql")

    if st.button("▶ Run Query", type="primary"):
        with st.spinner("Executing..."):
            results = execute_query(info["sql"])
        if results is not None:
            if len(results) == 0:
                st.info("Query returned 0 rows.")
            else:
                df = pd.DataFrame(results)
                st.dataframe(df, width="stretch", hide_index=True)
                st.caption(f"✅ {len(df)} rows returned")
                st.download_button("⬇ Download CSV", df.to_csv(index=False), f"{selected}.csv", "text/csv")

    st.divider()

    # ── Custom SQL ────────────────────────────────────────────────────────────
    st.subheader("✏️ Custom SQL Query")
    st.caption("Write and execute any SQL query against your PostgreSQL database.")

    custom_sql = st.text_area("SQL Query", height=150, placeholder="SELECT * FROM indians_players_list LIMIT 10;")

    col1, col2 = st.columns([1, 4])
    with col1:
        run_custom = st.button("▶ Execute", type="primary", key="run_custom")
    with col2:
        st.caption("⚠️ Only SELECT queries are recommended here.")

    if run_custom and custom_sql.strip():
        with st.spinner("Running query..."):
            results = execute_query(custom_sql)
        if results is not None:
            if len(results) == 0:
                st.info("Query returned 0 rows.")
            else:
                df = pd.DataFrame(results)
                st.dataframe(df, width="stretch", hide_index=True)
                st.caption(f"✅ {len(df)} rows | {len(df.columns)} columns")
