import streamlit as st

def show():
    st.markdown("""
    <div style="text-align:center; padding: 2rem 0 1rem;">
        <div style="font-size:4rem;">🏏</div>
        <h1 style="font-size:3rem; font-weight:900; margin:0; 
                   background:linear-gradient(135deg,#00c471,#00a3ff);
                   -webkit-background-clip:text; -webkit-text-fill-color:transparent;">
            Cricbuzz LiveStats
        </h1>
        <p style="font-size:1.2rem; color:#aaa; margin-top:.5rem;">
            Real-Time Cricket Insights &amp; SQL-Based Analytics
        </p>
    </div>
    """, unsafe_allow_html=True)

    st.divider()

    col1, col2, col3, col4 = st.columns(4)
    with col1:
        st.info("⚡ **Live Matches**\nReal-time scores and scorecards from the Cricbuzz API")
    with col2:
        st.success("📊 **Player Stats**\nTop batting and bowling rankings by format")
    with col3:
        st.warning("🔍 **SQL Analytics**\n25 practice queries from beginner to advanced")
    with col4:
        st.error("🛠 **CRUD Ops**\nManage players, teams, venues, and series")

    st.divider()

    st.subheader("🏗 Tech Stack")
    c1, c2, c3, c4, c5 = st.columns(5)
    c1.metric("Language", "Python")
    c2.metric("Frontend", "Streamlit")
    c3.metric("Database", "PostgreSQL")
    c4.metric("API", "Cricbuzz RapidAPI")
    c5.metric("Queries", "25")

    st.divider()

    st.subheader("📁 Project Structure")
    st.code("""
cricbuzz_app/
├── main.py                    # Entry point
├── schema.sql                 # DB schema + sample data
├── requirements.txt
├── .streamlit/
│   └── secrets.toml           # DB & API credentials
└── utils/
    ├── db_connection.py       # PostgreSQL helpers
    ├── api_client.py          # Cricbuzz REST API
    └── sql_queries.py         # 25 SQL practice queries
    """, language="text")

    st.subheader("⚙️ Setup Instructions")
    st.markdown("""
1. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```
2. **Create the database**
   ```bash
   createdb cricbuzz_db
   psql cricbuzz_db < schema.sql
   ```
3. **Configure secrets** — create `.streamlit/secrets.toml`:
   ```toml
   DB_HOST     = "localhost"
   DB_PORT     = "5432"
   DB_NAME     = "cricbuzz_db"
   DB_USER     = "postgres"
   DB_PASSWORD = "your_password"
   RAPIDAPI_KEY = "your_rapidapi_key"
   ```
4. **Run the app**
   ```bash
   streamlit run main.py
   ```
5. **Get your RapidAPI key** from [RapidAPI - Cricbuzz Cricket API](https://rapidapi.com/cricbuzz/api/cricbuzz-cricket/)
    """)
