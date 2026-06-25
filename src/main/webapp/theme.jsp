<%-- Shared dark theme CSS — include this in every page head --%>
<style>
    /* ── Reset ── */
    * { margin: 0; padding: 0; box-sizing: border-box; }

    /* ── Dark Theme Variables ── */
    :root {
        --bg:         #0d0d14;
        --surface:    #13111f;
        --surface2:   #1c1830;
        --purple:     #7c3aed;
        --purple-mid: #6d28d9;
        --purple-dim: #2e1a5e;
        --purple-glow:rgba(124,58,237,0.18);
        --text:       #e2e0f0;
        --text-dim:   #9490b5;
        --border:     #2a2448;
        --green:      #22c55e;
        --green-bg:   #052e16;
        --red:        #ef4444;
        --red-bg:     #1f0707;
        --yellow:     #f59e0b;
        --yellow-bg:  #1c1100;
        --blue:       #38bdf8;
    }

    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background-color: var(--bg);
        color: var(--text);
        min-height: 100vh;
    }

    /* ── Scrollbar ── */
    ::-webkit-scrollbar { width: 6px; }
    ::-webkit-scrollbar-track { background: var(--surface); }
    ::-webkit-scrollbar-thumb { background: var(--purple-dim); border-radius: 3px; }

    /* ── Navbar ── */
    .navbar {
        background: linear-gradient(90deg, #0d0d14 0%, #1a1035 100%);
        border-bottom: 1px solid var(--border);
        padding: 0 28px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        height: 58px;
        position: fixed;
        top: 0; left: 0; right: 0;
        z-index: 200;
    }
    .navbar-brand {
        display: flex; align-items: center; gap: 10px;
        font-size: 1.1rem; font-weight: 700; color: var(--text);
        text-decoration: none;
    }
    .navbar-brand span { color: var(--purple); }
    .navbar-right { display: flex; align-items: center; gap: 12px; }
    .navbar-user { font-size: 0.85rem; color: var(--text-dim); }
    .btn-logout {
        padding: 7px 16px; background: var(--purple-dim);
        color: var(--text); border: 1px solid var(--purple);
        border-radius: 6px; font-size: 0.85rem;
        text-decoration: none; cursor: pointer;
        transition: background 0.2s;
    }
    .btn-logout:hover { background: var(--purple-mid); }

    /* ── Sidebar ── */
    .sidebar {
        width: 230px;
        background: var(--surface);
        border-right: 1px solid var(--border);
        position: fixed;
        top: 58px; left: 0; bottom: 0;
        padding: 20px 0;
        overflow-y: auto;
    }
    .sidebar-section {
        font-size: 0.7rem; font-weight: 700; letter-spacing: 0.1em;
        color: var(--text-dim); padding: 12px 20px 4px;
        text-transform: uppercase;
    }
    .sidebar a {
        display: flex; align-items: center; gap: 10px;
        padding: 11px 20px;
        color: var(--text-dim);
        text-decoration: none;
        font-size: 0.9rem;
        border-left: 3px solid transparent;
        transition: all 0.15s;
    }
    .sidebar a:hover { background: var(--purple-glow); color: var(--text); border-left-color: var(--purple); }
    .sidebar a.active { background: var(--purple-glow); color: var(--purple); border-left-color: var(--purple); font-weight: 600; }
    .sidebar-divider { height: 1px; background: var(--border); margin: 10px 16px; }

    /* ── Main ── */
    .main {
        margin-left: 230px;
        margin-top: 58px;
        padding: 32px 36px;
        min-height: calc(100vh - 58px);
    }

    /* ── Page header ── */
    .page-header { margin-bottom: 26px; }
    .page-header h2 { font-size: 1.4rem; font-weight: 700; color: var(--text); }
    .page-header p  { font-size: 0.88rem; color: var(--text-dim); margin-top: 4px; }

    /* ── Stat Cards ── */
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 18px;
        margin-bottom: 30px;
    }
    .stat-card {
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: 12px;
        padding: 22px 24px;
        display: flex; align-items: center; gap: 18px;
        transition: border-color 0.2s;
    }
    .stat-card:hover { border-color: var(--purple); }
    .stat-icon { font-size: 2rem; }
    .stat-val  { font-size: 1.7rem; font-weight: 700; color: var(--purple); }
    .stat-lbl  { font-size: 0.82rem; color: var(--text-dim); margin-top: 2px; }

    /* ── Table ── */
    .table-wrap {
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: 12px;
        overflow: hidden;
    }
    .table-wrap table { width: 100%; border-collapse: collapse; font-size: 0.88rem; }
    .table-wrap thead th {
        background: var(--surface2);
        color: var(--purple);
        padding: 13px 16px; text-align: left;
        font-weight: 600; letter-spacing: 0.03em;
        border-bottom: 1px solid var(--border);
    }
    .table-wrap tbody tr { border-bottom: 1px solid var(--border); transition: background 0.1s; }
    .table-wrap tbody tr:last-child { border-bottom: none; }
    .table-wrap tbody tr:hover { background: var(--purple-glow); }
    .table-wrap tbody td { padding: 12px 16px; color: var(--text); vertical-align: middle; }

    /* ── Status badges ── */
    .badge {
        display: inline-block; padding: 3px 10px;
        border-radius: 20px; font-size: 0.78rem; font-weight: 600;
    }
    .badge-scheduled { background: #1a2744; color: var(--blue); border: 1px solid #1e3a6e; }
    .badge-completed  { background: var(--green-bg); color: var(--green); border: 1px solid #155534; }
    .badge-cancelled  { background: var(--red-bg); color: var(--red); border: 1px solid #7f1d1d; }

    /* ── Forms ── */
    .form-card {
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: 12px;
        padding: 30px 34px;
        max-width: 520px;
    }
    .form-card h3 { color: var(--purple); font-size: 1.1rem; margin-bottom: 22px; }
    .form-group { margin-bottom: 16px; }
    .form-group label {
        display: block; font-size: 0.82rem; font-weight: 600;
        color: var(--text-dim); margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.05em;
    }
    .form-group input,
    .form-group select,
    .form-group textarea {
        width: 100%; padding: 10px 14px;
        background: var(--surface2); color: var(--text);
        border: 1px solid var(--border); border-radius: 8px;
        font-size: 0.92rem; outline: none;
        transition: border-color 0.2s;
    }
    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus { border-color: var(--purple); }
    .form-group select option { background: var(--surface2); }
    .form-group input[readonly] { color: var(--text-dim); cursor: not-allowed; }

    /* ── Buttons ── */
    .btn {
        display: inline-block; padding: 10px 22px;
        border-radius: 8px; font-size: 0.92rem;
        font-weight: 600; border: none; cursor: pointer;
        text-decoration: none; transition: opacity 0.2s;
    }
    .btn:hover { opacity: 0.85; }
    .btn-primary  { background: var(--purple); color: #fff; }
    .btn-danger   { background: var(--red); color: #fff; }
    .btn-success  { background: var(--green); color: #000; }
    .btn-outline  { background: transparent; color: var(--purple); border: 1px solid var(--purple); }
    .btn-sm { padding: 5px 13px; font-size: 0.8rem; }
    .btn-block { width: 100%; text-align: center; }

    /* ── Alerts ── */
    .alert { padding: 11px 16px; border-radius: 8px; font-size: 0.88rem; margin-bottom: 18px; }
    .alert-success { background: var(--green-bg); color: var(--green); border: 1px solid #155534; }
    .alert-error   { background: var(--red-bg);   color: var(--red);   border: 1px solid #7f1d1d; }
    .alert-info    { background: #0c1a2e;          color: var(--blue);  border: 1px solid #1e3a6e; }

    /* ── Pagination ── */
    .pagination {
        display: flex; align-items: center; gap: 6px;
        justify-content: center; margin-top: 22px;
    }
    .pagination a, .pagination span {
        display: inline-flex; align-items: center; justify-content: center;
        min-width: 34px; height: 34px; padding: 0 10px;
        border-radius: 7px; font-size: 0.85rem;
        text-decoration: none; transition: all 0.15s;
    }
    .pagination a { background: var(--surface2); color: var(--text-dim); border: 1px solid var(--border); }
    .pagination a:hover { border-color: var(--purple); color: var(--purple); }
    .pagination .pg-active { background: var(--purple); color: #fff; border: 1px solid var(--purple); font-weight: 700; }
    .pagination .pg-disabled { background: var(--surface); color: var(--border); border: 1px solid var(--border); pointer-events: none; }

    /* ── Info rows (view pages) ── */
    .info-table { width: 100%; }
    .info-table tr { border-bottom: 1px solid var(--border); }
    .info-table tr:last-child { border-bottom: none; }
    .info-table td { padding: 12px 8px; font-size: 0.91rem; }
    .info-label { color: var(--text-dim); font-weight: 600; width: 40%; }
    .info-value { color: var(--text); }

    /* ── Search bar ── */
    .search-row { display: flex; gap: 10px; margin-bottom: 20px; }
    .search-row input {
        flex: 1; padding: 10px 14px;
        background: var(--surface2); color: var(--text);
        border: 1px solid var(--border); border-radius: 8px;
        font-size: 0.92rem; outline: none;
    }
    .search-row input:focus { border-color: var(--purple); }
</style>
