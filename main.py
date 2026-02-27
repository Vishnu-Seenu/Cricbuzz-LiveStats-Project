import streamlit as st

# ─── Page Config ─────────────────────────────────────────────────────────────
st.set_page_config(
    page_title="Cricbuzz LiveStats",
    page_icon="🏏",
    layout="wide",
    initial_sidebar_state="expanded",
)

# ─── Custom CSS ──────────────────────────────────────────────────────────────
st.markdown("""
<style>
    /* Hide Streamlit's auto-generated multipage nav */
    [data-testid="stSidebarNav"] { display: none; }
    /* Main background */
    .stApp { background-color: #0d1117; }

    /* Sidebar */
    [data-testid="stSidebar"] {
        background: linear-gradient(180deg, #161b22 0%, #0d1117 100%);
        border-right: 1px solid #30363d;
    }

    /* Cards / containers */
    [data-testid="stVerticalBlockBorderWrapper"] {
        border: 1px solid #30363d !important;
        border-radius: 12px !important;
        background: #161b22 !important;
    }

    /* Headers */
    h1, h2, h3 { color: #e6edf3 !important; }
    p, label, .stCaption { color: #8b949e !important; }

    /* Metrics */
    [data-testid="metric-container"] {
        background: #161b22;
        border: 1px solid #30363d;
        border-radius: 8px;
        padding: 0.75rem;
    }

    /* Tabs */
    .stTabs [data-baseweb="tab"] { color: #8b949e; }
    .stTabs [aria-selected="true"] { color: #58a6ff !important; border-bottom-color: #58a6ff !important; }

    /* Buttons */
    .stButton > button {
        background: linear-gradient(135deg, #238636, #2ea043);
        color: white;
        border: none;
        border-radius: 6px;
        font-weight: 600;
    }
    .stButton > button:hover { background: linear-gradient(135deg, #2ea043, #3fb950); }

    /* Dataframe */
    [data-testid="stDataFrame"] { border-radius: 8px; }

    /* Code blocks */
    .stCode { border-radius: 8px; }

    /* Selectbox / inputs */
    .stSelectbox > div > div, .stTextInput > div > div {
        background: #21262d !important;
        border: 1px solid #30363d !important;
        color: #e6edf3 !important;
    }

    /* Nav item active */
    .nav-link-selected { background: #1f6feb20 !important; border-radius: 6px; }
</style>
""", unsafe_allow_html=True)

# ─── Sidebar Navigation ───────────────────────────────────────────────────────
with st.sidebar:
    st.markdown("""
    <div style="text-align:center; padding:1rem 0;">
        <div style="font-size:2.5rem;">🏏</div>
        <div style="font-weight:900; font-size:1.1rem; color:#58a6ff;">Cricbuzz LiveStats</div>
        <div style="font-size:.75rem; color:#8b949e;">Real-Time Cricket Analytics</div>
    </div>
    """, unsafe_allow_html=True)

    st.divider()

    page = st.selectbox(
        "Navigate",
        ["🏠 Home", "⚡ Live Matches", "📊 Player Stats", "🔍 SQL Analytics", "🛠 CRUD Operations"],
        label_visibility="collapsed"
    )

    st.divider()
    st.markdown("""
    <div style="font-size:.75rem; color:#8b949e; text-align:center;">
        Built with ❤️ using<br/>
        Python • Streamlit • PostgreSQL
    </div>
    """, unsafe_allow_html=True)

# ─── Page Router ─────────────────────────────────────────────────────────────
if page == "🏠 Home":
    from pages.home import show
    show()

elif page == "⚡ Live Matches":
    from pages.live_matches import show
    show()

elif page == "📊 Player Stats":
    from pages.player_stats import show
    show()

elif page == "🔍 SQL Analytics":
    from pages.sql_analytics import show
    show()

elif page == "🛠 CRUD Operations":
    from pages.crud_operations import show
    show()
