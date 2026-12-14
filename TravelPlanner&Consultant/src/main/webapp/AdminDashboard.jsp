<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="Connection.DBConnection" %>

<%
    // Check admin login
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || role == null
            || !"admin".equalsIgnoreCase(role)) {

        response.sendRedirect(
            request.getContextPath() + "/loginform.html"
        );
        return;
    }

    // Dashboard statistics
    int totalFlights = 0;
    int totalTravelPlans = 0;
    int pendingBookings = 0;
    int cancelledBookings = 0;
    int approvedBookings = 0;
    String dbError = null;

    // Load statistics from Oracle
    try (Connection con = DBConnection.getConnection()) {

        if (con == null) {
            dbError = "Database connection failed. Check DBConnection.java.";
            application.log("Admin Dashboard: Database connection returned null.");
        } else {

            // 1. Total flight bookings
            String flightSql =
                "SELECT COUNT(*) FROM FLIGHT_BOOKINGS";

            try (PreparedStatement ps = con.prepareStatement(flightSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalFlights = rs.getInt(1);
                }
            }

            // 2. Total travel plans
            String travelSql =
                "SELECT COUNT(*) FROM TRAVELPLANS";

            try (PreparedStatement ps = con.prepareStatement(travelSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalTravelPlans = rs.getInt(1);
                }
            }

            // 3. Pending bookings
            String pendingSql =
                "SELECT COUNT(*) FROM FLIGHT_BOOKINGS " +
                "WHERE UPPER(TRIM(STATUS)) = 'PENDING'";

            try (PreparedStatement ps = con.prepareStatement(pendingSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    pendingBookings = rs.getInt(1);
                }
            }

            // 4. Cancelled bookings
            String cancelledSql =
                "SELECT COUNT(*) FROM FLIGHT_BOOKINGS " +
                "WHERE UPPER(TRIM(STATUS)) = 'CANCELLED'";

            try (PreparedStatement ps = con.prepareStatement(cancelledSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    cancelledBookings = rs.getInt(1);
                }
            }

            // 5. Approved bookings
            String approvedSql =
                "SELECT COUNT(*) FROM FLIGHT_BOOKINGS " +
                "WHERE UPPER(TRIM(STATUS)) = 'APPROVED'";

            try (PreparedStatement ps = con.prepareStatement(approvedSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    approvedBookings = rs.getInt(1);
                }
            }
        }

    } catch (Exception e) {
        dbError = "Unable to load dashboard statistics. Check the Eclipse console.";
        application.log("Admin Dashboard: Error loading statistics.", e);
    }

    int otherBookings = Math.max(
        0,
        totalFlights - pendingBookings - cancelledBookings
    );
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>WanderWise | Admin Dashboard</title>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --navy: #142b45;
            --navy-light: #203f5e;
            --teal: #08a6a6;
            --teal-light: #e1f8f6;
            --background: #f3f6fb;
            --text: #26374a;
            --muted: #78869a;
            --white: #ffffff;
            --border: #e8edf4;
            --shadow: 0 8px 28px rgba(20, 43, 69, 0.06);
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: var(--background);
            color: var(--text);
        }

        a {
            text-decoration: none;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */

        .sidebar {
            width: 250px;
            flex-shrink: 0;
            background: linear-gradient(180deg, #142b45, #0c1d30);
            color: white;
            padding: 28px 18px;
        }

        .brand {
            text-align: center;
            font-size: 25px;
            font-weight: 800;
            color: #55e0d1;
            margin-bottom: 10px;
        }

        .brand-subtitle {
            text-align: center;
            color: #b8c9d9;
            font-size: 11px;
            letter-spacing: 2px;
            margin-bottom: 40px;
        }

        .admin-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: #94a9bd;
            margin: 0 12px 15px;
        }

        .sidebar nav {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .sidebar nav a {
            padding: 14px;
            color: #dce7f1;
            border-radius: 10px;
            font-size: 14px;
            transition: 0.25s;
        }

        .sidebar nav a:hover,
        .sidebar nav a.active {
            background: linear-gradient(90deg, #087e8b, #0ca6a6);
            color: white;
            transform: translateX(3px);
        }

        .sidebar-bottom {
            margin-top: 55px;
            padding: 16px;
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 12px;
            font-size: 12px;
            color: #b8c9d9;
            line-height: 1.8;
        }

        .online-dot {
            display: inline-block;
            width: 8px;
            height: 8px;
            background: #45df9b;
            border-radius: 50%;
            margin-right: 6px;
        }

        /* Main content */

        .main-content {
            flex: 1;
            min-width: 0;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 28px;
        }

        .topbar h1 {
            font-size: 28px;
            color: var(--navy);
            margin-bottom: 7px;
        }

        .topbar p {
            font-size: 14px;
            color: var(--muted);
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .date-box,
        .admin-profile {
            background: white;
            padding: 12px 16px;
            border: 1px solid var(--border);
            border-radius: 12px;
            box-shadow: var(--shadow);
            font-size: 13px;
        }

        .admin-profile {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 700;
        }

        .avatar {
            width: 37px;
            height: 37px;
            border-radius: 50%;
            background: var(--teal-light);
            color: #087e8b;
            display: grid;
            place-items: center;
            font-size: 18px;
        }

        /* Database error message */

        .error-message {
            background: #fff0f0;
            color: #a82020;
            border: 1px solid #ffcaca;
            padding: 14px 18px;
            border-radius: 10px;
            margin-bottom: 22px;
            font-size: 14px;
        }

        /* Welcome banner */

        .welcome-box {
            position: relative;
            overflow: hidden;
            background: linear-gradient(115deg, #087e8b, #142b45);
            color: white;
            padding: 32px;
            border-radius: 20px;
            margin-bottom: 28px;
            box-shadow: 0 12px 30px rgba(8,126,139,0.17);
        }

        .welcome-box::after {
            content: "✈";
            position: absolute;
            right: 35px;
            top: -25px;
            font-size: 145px;
            opacity: 0.10;
            transform: rotate(-12deg);
        }

        .welcome-box h2 {
            font-size: 25px;
            margin-bottom: 12px;
            position: relative;
            z-index: 1;
        }

        .welcome-box p {
            max-width: 600px;
            color: #e2f8f7;
            line-height: 1.8;
            font-size: 14px;
            position: relative;
            z-index: 1;
        }

        .welcome-label {
            display: inline-block;
            background: rgba(255,255,255,0.14);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 30px;
            padding: 7px 12px;
            font-size: 11px;
            margin-bottom: 15px;
        }

        /* Statistics */

        .stats {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: white;
            padding: 23px;
            border: 1px solid var(--border);
            border-radius: 17px;
            box-shadow: var(--shadow);
            transition: transform 0.25s, box-shadow 0.25s;
            animation: fadeUp 0.55s ease both;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 14px 32px rgba(20,43,69,0.11);
        }

        .stat-card:nth-child(2) {
            animation-delay: 0.08s;
        }

        .stat-card:nth-child(3) {
            animation-delay: 0.16s;
        }

        .stat-card:nth-child(4) {
            animation-delay: 0.24s;
        }

        .stat-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            display: grid;
            place-items: center;
            font-size: 23px;
        }

        .icon-blue {
            background: #e9f1ff;
        }

        .icon-teal {
            background: #e1f8f6;
        }

        .icon-orange {
            background: #fff2df;
        }

        .icon-red {
            background: #ffebeb;
        }

        .stat-tag {
            color: var(--muted);
            font-size: 11px;
        }

        .stat-card h3 {
            font-size: 13px;
            color: var(--muted);
            font-weight: 500;
            margin-bottom: 9px;
        }

        .stat-card h2 {
            color: var(--navy);
            font-size: 32px;
        }

        .stat-link {
            display: inline-block;
            margin-top: 16px;
            font-size: 12px;
            font-weight: 700;
            color: var(--teal);
        }

        /* Panels */

        .panel-grid {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 22px;
            margin-bottom: 25px;
        }

        .panel {
            background: white;
            border: 1px solid var(--border);
            border-radius: 17px;
            padding: 24px;
            box-shadow: var(--shadow);
            min-width: 0;
        }

        .panel-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 24px;
        }

        .panel-header h2 {
            color: var(--navy);
            font-size: 17px;
        }

        .panel-header span {
            font-size: 12px;
            color: var(--muted);
        }

        .chart-container {
            position: relative;
            height: 260px;
        }

        /* Quick links */

        .quick-links {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

        .quick-link {
            display: block;
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 21px;
            color: var(--text);
            transition: 0.25s;
        }

        .quick-link:hover {
            border-color: var(--teal);
            transform: translateY(-4px);
            box-shadow: var(--shadow);
        }

        .quick-icon {
            width: 45px;
            height: 45px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            background: var(--teal-light);
            font-size: 22px;
            margin-bottom: 15px;
        }

        .quick-link h3 {
            font-size: 15px;
            margin-bottom: 9px;
            color: var(--navy);
        }

        .quick-link p {
            font-size: 12px;
            color: var(--muted);
            line-height: 1.7;
        }

        .open-link {
            display: inline-block;
            margin-top: 16px;
            color: var(--teal);
            font-size: 12px;
            font-weight: 700;
        }

        /* Footer */

        .footer {
            text-align: center;
            color: var(--muted);
            font-size: 12px;
            padding: 22px 0 5px;
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(12px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */

        @media (max-width: 1150px) {
            .stats {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .panel-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 750px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 20px;
            }

            .brand-subtitle {
                margin-bottom: 20px;
            }

            .sidebar nav {
                flex-direction: row;
                flex-wrap: wrap;
            }

            .sidebar nav a {
                padding: 11px;
            }

            .sidebar-bottom {
                margin-top: 20px;
            }

            .main-content {
                padding: 20px;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            .topbar-right {
                flex-wrap: wrap;
            }
        }

        @media (max-width: 480px) {
            .stats,
            .quick-links {
                grid-template-columns: 1fr;
            }

            .welcome-box {
                padding: 24px;
            }

            .welcome-box h2 {
                font-size: 21px;
            }

            .topbar h1 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- Sidebar -->

    <aside class="sidebar">

        <div class="brand">✈ WanderWise</div>

        <div class="brand-subtitle">
            TRAVEL MANAGEMENT
        </div>

        <div class="admin-label">
            Main Menu
        </div>

        <nav>

            <a class="active"
               href="<%= request.getContextPath() %>/AdminDashboard.jsp">
                🏠 &nbsp; Dashboard
            </a>

            <a href="<%= request.getContextPath() %>/AdminFlightBookings.jsp">
                ✈️ &nbsp; Flight Bookings
            </a>

            <a href="<%= request.getContextPath() %>/AdminTravelPlans.jsp">
                🗺️ &nbsp; Travel Plans
            </a>

          

            <a href="<%= request.getContextPath() %>/LogoutServlet"
               onclick="return confirm('Are you sure you want to logout?');">
                🚪 &nbsp; Logout
            </a>

        </nav>

        <div class="sidebar-bottom">
            <span class="online-dot"></span>
            Admin panel active
            <br>
            WanderWise Management System
        </div>

    </aside>

    <!-- Main content -->

    <main class="main-content">

        <header class="topbar">

            <div>
                <h1>Dashboard Overview</h1>
                <p>Welcome to your WanderWise administration panel.</p>
            </div>

            <div class="topbar-right">

                <div class="date-box">
                    📅 <span id="liveDate">Loading date...</span>
                    <br>
                    <span id="liveClock"></span>
                </div>

                <div class="admin-profile">

                    <div class="avatar">👤</div>

                    <div>
                        <div><%= username %></div>
                        <small style="color:#78869a;">
                            Administrator
                        </small>
                    </div>

                </div>

            </div>

        </header>

        <% if (dbError != null) { %>

            <div class="error-message">
                ⚠️ <%= dbError %>
            </div>

        <% } %>

        <!-- Welcome banner -->

        <section class="welcome-box">

            <div class="welcome-label">
                ✦ ADMIN CONTROL CENTER
            </div>

            <h2>Welcome back, Admin! 👋</h2>

            <p>
                Manage your travel operations from one place.
                Review flight bookings, monitor travel plans,
                and keep track of booking activity through your dashboard.
            </p>

        </section>

        <!-- Statistics -->

        <section class="stats">

            <div class="stat-card">

                <div class="stat-top">
                    <div class="stat-icon icon-blue">✈️</div>
                    <span class="stat-tag">All records</span>
                </div>

                <h3>Total Flight Bookings</h3>
                <h2><%= totalFlights %></h2>

                <a class="stat-link"
                   href="<%= request.getContextPath() %>/AdminFlightBookings.jsp">
                    View bookings →
                </a>

            </div>

            <div class="stat-card">

                <div class="stat-top">
                    <div class="stat-icon icon-teal">🗺️</div>
                    <span class="stat-tag">All requests</span>
                </div>

                <h3>Total Travel Plans</h3>
                <h2><%= totalTravelPlans %></h2>

                <a class="stat-link"
                   href="<%= request.getContextPath() %>/AdminTravelPlans.jsp">
                    View travel plans →
                </a>

            </div>

            <div class="stat-card">

                <div class="stat-top">
                    <div class="stat-icon icon-orange">⏳</div>
                    <span class="stat-tag">Needs attention</span>
                </div>

                <h3>Pending Bookings</h3>
                <h2><%= pendingBookings %></h2>

                <a class="stat-link"
                   href="<%= request.getContextPath() %>/AdminFlightBookings.jsp">
                    Review requests →
                </a>

            </div>

            <div class="stat-card">

                <div class="stat-top">
                    <div class="stat-icon icon-red">✖️</div>
                    <span class="stat-tag">Cancelled</span>
                </div>

                <h3>Cancelled Bookings</h3>
                <h2><%= cancelledBookings %></h2>

                

            </div>



       
    </main>

</div>

<script>

    // Live date and clock

    function updateClock() {

        const now = new Date();

        document.getElementById("liveDate").textContent =
            now.toLocaleDateString("en-IN", {
                day: "2-digit",
                month: "short",
                year: "numeric"
            });

        document.getElementById("liveClock").textContent =
            now.toLocaleTimeString("en-IN", {
                hour: "2-digit",
                minute: "2-digit",
                second: "2-digit"
            });
    }

    updateClock();
    setInterval(updateClock, 1000);

    // Database values supplied by JSP

    const totalFlights = <%= totalFlights %>;
    const totalTravelPlans = <%= totalTravelPlans %>;
    const pendingBookings = <%= pendingBookings %>;
    const cancelledBookings = <%= cancelledBookings %>;
    const approvedBookings = <%= approvedBookings %>;

    const otherBookings = Math.max(
        0,
        totalFlights -
        pendingBookings -
        cancelledBookings -
        approvedBookings
    );

    // Flight and travel plan overview chart

    new Chart(document.getElementById("overviewChart"), {

        type: "bar",

        data: {

            labels: [
                "Flight Bookings",
                "Travel Plans"
            ],

            datasets: [{

                label: "Total Records",

                data: [
                    totalFlights,
                    totalTravelPlans
                ],

                backgroundColor: [
                    "#087e8b",
                    "#4779c4"
                ],

                borderRadius: 9,
                maxBarThickness: 70
            }]
        },

        options: {

            responsive: true,
            maintainAspectRatio: false,

            plugins: {
                legend: {
                    display: false
                }
            },

            scales: {

                y: {
                    beginAtZero: true,

                    ticks: {
                        precision: 0
                    },

                    grid: {
                        color: "#edf1f6"
                    }
                },

                x: {
                    grid: {
                        display: false
                    }
                }
            }
        }
    });

    // Booking status chart

    new Chart(document.getElementById("statusChart"), {

        type: "doughnut",

        data: {

            labels: [
                "Pending",
                "Approved",
                "Cancelled",
                "Other statuses"
            ],

            datasets: [{

                data: [
                    pendingBookings,
                    approvedBookings,
                    cancelledBookings,
                    otherBookings
                ],

                backgroundColor: [
                    "#f4ad48",
                    "#20b875",
                    "#ed6b75",
                    "#4779c4"
                ],

                borderWidth: 0,
                hoverOffset: 7
            }]
        },

        options: {

            responsive: true,
            maintainAspectRatio: false,
            cutout: "68%",

            plugins: {

                legend: {

                    position: "bottom",

                    labels: {
                        padding: 18,
                        usePointStyle: true
                    }
                }
            }
        }
    });

</script>

</body>
</html>