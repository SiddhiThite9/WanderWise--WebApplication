<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="Connection.DBConnection" %>

<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || role == null
            || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect(
            request.getContextPath() + "/loginform.html"
        );
        return;
    }

    int totalPlans = 0;
    int totalTravellers = 0;
    double totalBudget = 0;
    double averageBudget = 0;

    String summarySQL =
        "SELECT COUNT(*) AS TOTAL_PLANS, " +
        "NVL(SUM(TRAVELLERS), 0) AS TOTAL_TRAVELLERS, " +
        "NVL(SUM(BUDGET), 0) AS TOTAL_BUDGET, " +
        "NVL(AVG(BUDGET), 0) AS AVG_BUDGET " +
        "FROM TRAVELPLANS";

    try (Connection con = DBConnection.getConnection()) {

        if (con != null) {
            try (PreparedStatement ps = con.prepareStatement(summarySQL);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalPlans = rs.getInt("TOTAL_PLANS");
                    totalTravellers = rs.getInt("TOTAL_TRAVELLERS");
                    totalBudget = rs.getDouble("TOTAL_BUDGET");
                    averageBudget = rs.getDouble("AVG_BUDGET");
                }
            }
        } else {
            application.log("Database connection returned null.");
        }

    } catch (SQLException e) {
        application.log("Error loading travel plan statistics", e);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Travel Plans | WanderWise Admin</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

:root {
    --navy: #142b45;
    --teal: #079b9b;
    --background: #f3f6fb;
    --text: #26374a;
    --muted: #78869a;
    --border: #e6edf4;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: var(--background);
    color: var(--text);
}

.layout {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */

.sidebar {
    width: 245px;
    flex-shrink: 0;
    background: linear-gradient(180deg, #142b45, #0c1d30);
    padding: 28px 18px;
    color: white;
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
    color: #aebfd0;
    font-size: 10px;
    letter-spacing: 2px;
    margin-bottom: 38px;
}

.menu-label {
    color: #94a9bd;
    font-size: 11px;
    letter-spacing: 1px;
    margin: 0 12px 15px;
}

.sidebar nav {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.sidebar nav a {
    display: block;
    padding: 14px 12px;
    border-radius: 9px;
    color: #dce7f1;
    font-size: 14px;
    text-decoration: none;
    transition: 0.25s;
}

.sidebar nav a:hover,
.sidebar nav a.active {
    background: linear-gradient(90deg, #087e8b, #0ca6a6);
    color: white;
}

.sidebar-bottom {
    margin-top: 45px;
    padding: 15px;
    border: 1px solid #34495e;
    border-radius: 12px;
    font-size: 12px;
    line-height: 1.8;
    color: #b8c9d9;
}

/* Main content */

.main {
    flex: 1;
    min-width: 0;
    padding: 30px;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 28px;
}

.topbar h1 {
    color: var(--navy);
    font-size: 28px;
    margin-bottom: 7px;
}

.topbar p {
    color: var(--muted);
    font-size: 14px;
}

.admin-profile {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px 16px;
    background: white;
    border: 1px solid var(--border);
    border-radius: 12px;
    box-shadow: 0 5px 20px rgba(20,43,69,0.04);
}

.avatar {
    width: 38px;
    height: 38px;
    display: grid;
    place-items: center;
    background: #e1f8f6;
    border-radius: 50%;
    font-size: 19px;
}

/* Banner */

.banner {
    background: linear-gradient(115deg, #087e8b, #142b45);
    color: white;
    padding: 28px;
    border-radius: 17px;
    margin-bottom: 25px;
    box-shadow: 0 10px 25px rgba(8,126,139,0.13);
}

.banner h2 {
    margin-bottom: 10px;
    font-size: 24px;
}

.banner p {
    font-size: 14px;
    line-height: 1.8;
    color: #e0f7f7;
}

/* Statistics */

.stats {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
    margin-bottom: 25px;
}

.stat-card {
    background: white;
    padding: 23px;
    border: 1px solid var(--border);
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(20,43,69,0.04);
    transition: 0.25s;
}

.stat-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 25px rgba(20,43,69,0.09);
}

.stat-icon {
    font-size: 28px;
    margin-bottom: 15px;
}

.stat-card p {
    color: var(--muted);
    font-size: 13px;
    margin-bottom: 9px;
}

.stat-card h2 {
    color: var(--navy);
    font-size: 30px;
}

.stat-card.plans {
    border-bottom: 4px solid #4779c4;
}

.stat-card.travellers {
    border-bottom: 4px solid #079b9b;
}

.stat-card.budget {
    border-bottom: 4px solid #20a56b;
}

/* Table panel */

.panel {
    background: white;
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 23px;
    box-shadow: 0 5px 20px rgba(20,43,69,0.04);
}

.panel-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 20px;
}

.panel-header h2 {
    color: var(--navy);
    font-size: 19px;
}

.record-count {
    font-size: 12px;
    color: var(--muted);
}

/* Search and filters */

.toolbar {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-bottom: 20px;
}

.search-box,
.filter-box,
.sort-box {
    padding: 12px 14px;
    border: 1px solid #dce5ef;
    border-radius: 9px;
    background: white;
    font-size: 13px;
    outline: none;
}

.search-box {
    flex: 1;
    min-width: 200px;
}

.search-box:focus,
.filter-box:focus,
.sort-box:focus {
    border-color: var(--teal);
    box-shadow: 0 0 0 3px rgba(7,155,155,0.10);
}

/* Table */

.table-container {
    width: 100%;
    overflow-x: auto;
    border: 1px solid var(--border);
    border-radius: 11px;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 1150px;
}

thead {
    background: #edf4fa;
}

th {
    padding: 15px 13px;
    color: #42566d;
    text-align: left;
    font-size: 12px;
    text-transform: uppercase;
    white-space: nowrap;
}

td {
    padding: 15px 13px;
    border-bottom: 1px solid #edf1f6;
    font-size: 13px;
    white-space: nowrap;
}

tbody tr {
    transition: background 0.2s;
}

tbody tr:hover {
    background: #f7fbff;
}

tbody tr:last-child td {
    border-bottom: none;
}

.plan-id {
    color: #087e8b;
    font-weight: 800;
}

.username {
    font-weight: 700;
    color: var(--navy);
}

.destination {
    font-weight: 700;
    color: #087e8b;
}

.budget {
    font-weight: 700;
    color: #16784b;
}

.travel-type {
    display: inline-block;
    padding: 6px 10px;
    background: #e1f8f6;
    color: #087e8b;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
}

.message {
    text-align: center;
    padding: 35px;
    color: var(--muted);
}

.footer {
    text-align: center;
    padding: 25px 0 5px;
    color: var(--muted);
    font-size: 12px;
}

/* Responsive */

@media (max-width: 1100px) {
    .stats {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media (max-width: 850px) {
    .layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
    }

    .sidebar nav {
        flex-direction: row;
        flex-wrap: wrap;
    }

    .sidebar-bottom {
        margin-top: 20px;
    }

    .main {
        padding: 20px;
    }

    .topbar {
        align-items: flex-start;
        flex-direction: column;
    }
}

@media (max-width: 520px) {
    .stats {
        grid-template-columns: 1fr;
    }

    .toolbar {
        flex-direction: column;
    }

    .search-box {
        min-width: 0;
        width: 100%;
    }

    .topbar h1 {
        font-size: 23px;
    }
}
</style>
</head>

<body>

<div class="layout">

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="brand">✈ WanderWise</div>
        <div class="brand-subtitle">TRAVEL MANAGEMENT</div>

        <div class="menu-label">MAIN MENU</div>

        <nav>
            <a href="${pageContext.request.contextPath}/AdminDashboard.jsp">
                🏠 &nbsp; Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/AdminFlightBookings.jsp">
                ✈️ &nbsp; Flight Bookings
            </a>

            <a class="active"
               href="${pageContext.request.contextPath}/AdminTravelPlans.jsp">
                🗺️ &nbsp; Travel Plans
            </a>

            <a href="${pageContext.request.contextPath}/LogoutServlet"
               onclick="return confirm('Are you sure you want to logout?');">
                🚪 &nbsp; Logout
            </a>
        </nav>

        <div class="sidebar-bottom">
            ✦ Admin Control Center
            <br>
            Review user travel requests.
        </div>

    </aside>

    <!-- Main content -->
    <main class="main">

        <header class="topbar">
            <div>
                <h1>Travel Plans 🌍</h1>
                <p>Explore and review travel requests submitted by users.</p>
            </div>

            <div class="admin-profile">
                <div class="avatar">👤</div>
                <div>
                    <strong><%= username %></strong>
                    <div style="font-size:11px;color:#78869a;margin-top:3px;">
                        Administrator
                    </div>
                </div>
            </div>
        </header>

        <section class="banner">
            <h2>Explore Travel Requests</h2>
            <p>
                Review user destinations, travel durations, budgets,
                and estimated expenses from one convenient dashboard.
            </p>
        </section>

        <!-- Statistics -->
        <section class="stats">

            <div class="stat-card plans">
                <div class="stat-icon">🗺️</div>
                <p>Total Travel Plans</p>
                <h2><%= totalPlans %></h2>
            </div>

            <div class="stat-card travellers">
                <div class="stat-icon">👥</div>
                <p>Total Travellers</p>
                <h2><%= totalTravellers %></h2>
            </div>

            <div class="stat-card budget">
                <div class="stat-icon">💰</div>
                <p>Average Budget per Plan</p>
                <h2>₹<%= String.format("%,.2f", averageBudget) %></h2>
            </div>

        </section>

        <!-- Travel plan table -->
        <section class="panel">

            <div class="panel-header">
                <h2>📋 Travel Search History</h2>

                <span class="record-count">
                    <%= totalPlans %> total plans
                </span>
            </div>

            <div class="toolbar">

                <input
                    type="text"
                    id="searchInput"
                    class="search-box"
                    placeholder="🔍 Search plan ID, username or destination...">

                <select id="budgetFilter" class="filter-box">
                    <option value="all">All Budgets</option>
                    <option value="low">Below ₹10,000</option>
                    <option value="medium">₹10,000 – ₹50,000</option>
                    <option value="high">Above ₹50,000</option>
                </select>

                <select id="sortOrder" class="sort-box">
                    <option value="newest">Newest First</option>
                    <option value="budgetHigh">Highest Budget</option>
                    <option value="budgetLow">Lowest Budget</option>
                </select>

            </div>

            <div class="table-container">

                <table id="plansTable">

                    <thead>
                        <tr>
                            <th>Plan ID</th>
                            <th>User Name</th>
                            <th>Destination</th>
                            <th>Travellers</th>
                            <th>Days</th>
                            <th>Budget</th>
                            <th>Estimated Cost</th>
                            <th>Travel Type</th>
                            <th>Search Date</th>
                        </tr>
                    </thead>

                    <tbody id="plansBody">

                    <%
                        String plansSQL =
                            "SELECT PLAN_ID, USER_NAME, DESTINATION, " +
                            "TRAVELLERS, DAYS, BUDGET, ESTIMATED_COST, " +
                            "TRAVEL_TYPE, CREATED_AT " +
                            "FROM TRAVELPLANS ORDER BY PLAN_ID DESC";

                        boolean found = false;

                        try (Connection con = DBConnection.getConnection()) {

                            if (con == null) {
                                throw new SQLException("Database connection failed.");
                            }

                            try (PreparedStatement ps = con.prepareStatement(plansSQL);
                                 ResultSet rs = ps.executeQuery()) {

                                while (rs.next()) {
                                    found = true;

                                    int planId = rs.getInt("PLAN_ID");
                                    String planUser = rs.getString("USER_NAME");
                                    String destination = rs.getString("DESTINATION");
                                    int travellers = rs.getInt("TRAVELLERS");
                                    int days = rs.getInt("DAYS");
                                    java.math.BigDecimal budget =
                                        rs.getBigDecimal("BUDGET");
                                    java.math.BigDecimal estimatedCost =
                                        rs.getBigDecimal("ESTIMATED_COST");
                                    String travelType = rs.getString("TRAVEL_TYPE");
                                    Timestamp createdAt = rs.getTimestamp("CREATED_AT");

                                    double budgetValue =
                                        budget == null ? 0 : budget.doubleValue();
                    %>

                        <tr data-budget="<%= budgetValue %>"
                            data-planid="<%= planId %>">

                            <td class="plan-id">
                                #<%= planId %>
                            </td>

                            <td class="username">
                                <%= planUser == null ? "N/A" : planUser %>
                            </td>

                            <td class="destination">
                                📍 <%= destination == null ? "N/A" : destination %>
                            </td>

                            <td>👥 <%= travellers %></td>

                            <td><%= days %> days</td>

                            <td class="budget">
                                ₹<%= budget == null
                                    ? "0.00"
                                    : String.format("%,.2f", budget.doubleValue()) %>
                            </td>

                            <td>
                                <%= estimatedCost == null
                                    ? "Not calculated"
                                    : "₹" + String.format("%,.2f",
                                        estimatedCost.doubleValue()) %>
                            </td>

                            <td>
                                <span class="travel-type">
                                    <%= travelType == null
                                        ? "N/A" : travelType %>
                                </span>
                            </td>

                            <td>
                                <%= createdAt == null ? "N/A" : createdAt %>
                            </td>

                        </tr>

                    <%
                                }
                            }

                        } catch (SQLException e) {
                            application.log("Error loading travel plans", e);
                    %>

                        <tr>
                            <td colspan="9" class="message">
                                Unable to load travel plans.
                                Please check the database connection.
                            </td>
                        </tr>

                    <%
                        }

                        if (!found) {
                    %>

                        <tr>
                            <td colspan="9" class="message">
                                No travel plans found.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>
                </table>

            </div>

            <p id="noMatches" class="message" style="display:none;">
                No travel plans match your search or selected budget.
            </p>

        </section>

        <footer class="footer">
            © 2026 WanderWise | Travel Plan Management
        </footer>

    </main>

</div>

<script>
    const searchInput = document.getElementById("searchInput");
    const budgetFilter = document.getElementById("budgetFilter");
    const sortOrder = document.getElementById("sortOrder");
    const plansBody = document.getElementById("plansBody");
    const noMatches = document.getElementById("noMatches");

    function filterAndSortPlans() {
        const searchText = searchInput.value.toLowerCase().trim();
        const budgetChoice = budgetFilter.value;

        const rows = Array.from(plansBody.querySelectorAll("tr"))
            .filter(row => row.dataset.planid !== undefined);

        rows.forEach(function(row) {
            const rowText = row.innerText.toLowerCase();
            const budget = Number(row.dataset.budget || 0);

            const matchesSearch = rowText.includes(searchText);

            let matchesBudget = true;

            if (budgetChoice === "low") {
                matchesBudget = budget < 10000;
            } else if (budgetChoice === "medium") {
                matchesBudget = budget >= 10000 && budget <= 50000;
            } else if (budgetChoice === "high") {
                matchesBudget = budget > 50000;
            }

            row.style.display =
                matchesSearch && matchesBudget ? "" : "none";
        });

        const order = sortOrder.value;

        rows.sort(function(a, b) {
            const budgetA = Number(a.dataset.budget || 0);
            const budgetB = Number(b.dataset.budget || 0);
            const idA = Number(a.dataset.planid || 0);
            const idB = Number(b.dataset.planid || 0);

            if (order === "budgetHigh") {
                return budgetB - budgetA;
            }

            if (order === "budgetLow") {
                return budgetA - budgetB;
            }

            return idB - idA;
        });

        rows.forEach(row => plansBody.appendChild(row));

        const visibleCount = rows.filter(
            row => row.style.display !== "none"
        ).length;

        noMatches.style.display =
            visibleCount === 0 ? "block" : "none";
    }

    searchInput.addEventListener("input", filterAndSortPlans);
    budgetFilter.addEventListener("change", filterAndSortPlans);
    sortOrder.addEventListener("change", filterAndSortPlans);
</script>

</body>
</html>