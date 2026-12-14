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

    int totalBookings = 0;
    int pendingCount = 0;
    int approvedCount = 0;
    int rejectedCount = 0;
    int cancelledCount = 0;

    String adminMessage =
        (String) session.getAttribute("adminMessage");

    if (adminMessage != null) {
        session.removeAttribute("adminMessage");
    }

    String sql =
        "SELECT BOOKING_ID, PASSENGER_NAME, SOURCE_CITY, " +
        "DESTINATION_CITY, DEPARTURE_DATE, RETURN_DATE, " +
        "TRIP_TYPE, PASSENGERS, STATUS " +
        "FROM FLIGHT_BOOKINGS ORDER BY BOOKING_ID DESC";

    try (Connection con = DBConnection.getConnection()) {

        if (con == null) {
            throw new SQLException("Database connection failed.");
        }

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                totalBookings++;

                String status = rs.getString("STATUS");

                if (status == null || status.trim().isEmpty()) {
                    status = "PENDING";
                }

                status = status.trim().toUpperCase();

                switch (status) {
                    case "PENDING":
                        pendingCount++;
                        break;

                    case "APPROVED":
                        approvedCount++;
                        break;

                    case "REJECTED":
                        rejectedCount++;
                        break;

                    case "CANCELLED":
                        cancelledCount++;
                        break;
                }
            }
        }

    } catch (SQLException e) {
        application.log("Error counting flight bookings", e);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Flight Bookings | WanderWise Admin</title>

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

/* Page banner */

.banner {
    background: linear-gradient(115deg, #087e8b, #142b45);
    color: white;
    padding: 27px;
    border-radius: 17px;
    margin-bottom: 25px;
    box-shadow: 0 10px 25px rgba(8,126,139,0.13);
}

.banner h2 {
    margin-bottom: 9px;
    font-size: 23px;
}

.banner p {
    font-size: 14px;
    line-height: 1.7;
    color: #e0f7f7;
}

/* Notifications */

.notification {
    padding: 14px 18px;
    margin-bottom: 20px;
    border-radius: 10px;
    font-size: 14px;
    font-weight: 600;
}

.success {
    background: #dcfce7;
    color: #166534;
}

.error {
    background: #fee2e2;
    color: #991b1b;
}

/* Summary cards */

.stats {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 15px;
    margin-bottom: 25px;
}

.stat-card {
    background: white;
    padding: 20px;
    border-radius: 15px;
    border: 1px solid var(--border);
    box-shadow: 0 5px 20px rgba(20,43,69,0.04);
    transition: 0.25s;
}

.stat-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 25px rgba(20,43,69,0.09);
}

.stat-icon {
    font-size: 25px;
    margin-bottom: 15px;
}

.stat-card p {
    color: var(--muted);
    font-size: 12px;
    margin-bottom: 9px;
}

.stat-card h2 {
    color: var(--navy);
    font-size: 29px;
}

.stat-card.total {
    border-bottom: 4px solid #4779c4;
}

.stat-card.pending {
    border-bottom: 4px solid #f4ad48;
}

.stat-card.approved {
    border-bottom: 4px solid #20a56b;
}

.stat-card.rejected {
    border-bottom: 4px solid #ed6b75;
}

.stat-card.cancelled {
    border-bottom: 4px solid #8a94a6;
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

/* Search and filter */

.toolbar {
    display: flex;
    gap: 12px;
    margin-bottom: 20px;
}

.search-box,
.filter-box {
    padding: 12px 14px;
    border: 1px solid #dce5ef;
    border-radius: 9px;
    background: white;
    font-size: 13px;
    outline: none;
}

.search-box {
    flex: 1;
    min-width: 0;
}

.search-box:focus,
.filter-box:focus {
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
    min-width: 1200px;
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
    letter-spacing: 0.3px;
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

.booking-id {
    color: #087e8b;
    font-weight: 800;
}

.passenger {
    font-weight: 700;
    color: var(--navy);
}

/* Status badges */

.status {
    display: inline-block;
    padding: 7px 11px;
    border-radius: 30px;
    font-size: 11px;
    font-weight: 800;
    text-transform: capitalize;
}

.status-pending {
    background: #fff3d9;
    color: #a36500;
}

.status-approved {
    background: #dcfce7;
    color: #166534;
}

.status-rejected {
    background: #fee2e2;
    color: #991b1b;
}

.status-cancelled {
    background: #e9edf3;
    color: #526174;
}

.status-unknown {
    background: #e0f2fe;
    color: #075985;
}

/* Buttons */

.action-form {
    display: inline-flex;
    gap: 5px;
}

.btn {
    border: none;
    border-radius: 7px;
    padding: 9px 11px;
    font-size: 11px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s;
}

.btn:hover {
    transform: translateY(-1px);
    filter: brightness(0.95);
}

.approve-btn {
    background: #dcfce7;
    color: #166534;
}

.reject-btn {
    background: #fee2e2;
    color: #991b1b;
}

.processed {
    color: #78869a;
    font-size: 12px;
    font-weight: 600;
}

.no-results {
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

@media (max-width: 1250px) {
    .stats {
        grid-template-columns: repeat(3, minmax(0, 1fr));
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

    .stats {
        grid-template-columns: repeat(2, minmax(0, 1fr));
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

            <a class="active"
               href="${pageContext.request.contextPath}/AdminFlightBookings.jsp">
                ✈️ &nbsp; Flight Bookings
            </a>

            <a href="${pageContext.request.contextPath}/AdminTravelPlans.jsp">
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
            Manage bookings and requests.
        </div>

    </aside>

    <!-- Main -->
    <main class="main">

        <header class="topbar">
            <div>
                <h1>Flight Bookings ✈️</h1>
                <p>Review and manage passenger reservations.</p>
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
            <h2>Flight Management Center</h2>
            <p>
                Monitor passenger reservations, review pending requests,
                and manage booking statuses from one place.
            </p>
        </section>

        <% if (adminMessage != null) {
               boolean isError = adminMessage.startsWith("ERROR:");
               String displayMessage = isError
                   ? adminMessage.substring(6).trim()
                   : adminMessage;
        %>
            <div class="notification <%= isError ? "error" : "success" %>">
                <%= displayMessage %>
            </div>
        <% } %>

        <!-- Summary cards -->
        <section class="stats">

            <div class="stat-card total">
                <div class="stat-icon">✈️</div>
                <p>Total Bookings</p>
                <h2><%= totalBookings %></h2>
            </div>

            <div class="stat-card pending">
                <div class="stat-icon">⏳</div>
                <p>Pending</p>
                <h2><%= pendingCount %></h2>
            </div>

            <div class="stat-card approved">
                <div class="stat-icon">✅</div>
                <p>Approved</p>
                <h2><%= approvedCount %></h2>
            </div>

            <div class="stat-card rejected">
                <div class="stat-icon">❌</div>
                <p>Rejected</p>
                <h2><%= rejectedCount %></h2>
            </div>

            <div class="stat-card cancelled">
                <div class="stat-icon">🚫</div>
                <p>Cancelled</p>
                <h2><%= cancelledCount %></h2>
            </div>

        </section>

        <!-- Booking table -->
        <section class="panel">

            <div class="panel-header">
                <h2>📋 All Flight Reservations</h2>
                <span class="record-count">
                    <%= totalBookings %> total records
                </span>
            </div>

            <div class="toolbar">

                <input
                    type="text"
                    id="searchInput"
                    class="search-box"
                    placeholder="🔍 Search ID, passenger, source or destination...">

                <select id="statusFilter" class="filter-box">
                    <option value="all">All Statuses</option>
                    <option value="pending">Pending</option>
                    <option value="approved">Approved</option>
                    <option value="rejected">Rejected</option>
                    <option value="cancelled">Cancelled</option>
                </select>

            </div>

            <div class="table-container">

                <table id="bookingTable">

                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Passenger</th>
                            <th>Source</th>
                            <th>Destination</th>
                            <th>Departure</th>
                            <th>Return</th>
                            <th>Trip Type</th>
                            <th>Passengers</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        boolean found = false;

                        try (Connection con = DBConnection.getConnection()) {

                            if (con == null) {
                                throw new SQLException("Database connection failed.");
                            }

                            try (PreparedStatement ps = con.prepareStatement(sql);
                                 ResultSet rs = ps.executeQuery()) {

                                while (rs.next()) {
                                    found = true;

                                    int bookingId = rs.getInt("BOOKING_ID");

                                    String status = rs.getString("STATUS");

                                    if (status == null || status.trim().isEmpty()) {
                                        status = "PENDING";
                                    }

                                    status = status.trim().toUpperCase();

                                    String statusClass;

                                    switch (status) {
                                        case "PENDING":
                                            statusClass = "status-pending";
                                            break;
                                        case "APPROVED":
                                            statusClass = "status-approved";
                                            break;
                                        case "REJECTED":
                                            statusClass = "status-rejected";
                                            break;
                                        case "CANCELLED":
                                            statusClass = "status-cancelled";
                                            break;
                                        default:
                                            statusClass = "status-unknown";
                                    }
                    %>

                        <tr>
                            <td class="booking-id">
                                #<%= bookingId %>
                            </td>

                            <td class="passenger">
                                <%= rs.getString("PASSENGER_NAME") == null
                                    ? "N/A" : rs.getString("PASSENGER_NAME") %>
                            </td>

                            <td>
                                <%= rs.getString("SOURCE_CITY") == null
                                    ? "N/A" : rs.getString("SOURCE_CITY") %>
                            </td>

                            <td>
                                <%= rs.getString("DESTINATION_CITY") == null
                                    ? "N/A" : rs.getString("DESTINATION_CITY") %>
                            </td>

                            <td>
                                <%= rs.getDate("DEPARTURE_DATE") == null
                                    ? "N/A" : rs.getDate("DEPARTURE_DATE") %>
                            </td>

                            <td>
                                <%= rs.getDate("RETURN_DATE") == null
                                    ? "N/A" : rs.getDate("RETURN_DATE") %>
                            </td>

                            <td>
                                <%= rs.getString("TRIP_TYPE") == null
                                    ? "N/A" : rs.getString("TRIP_TYPE") %>
                            </td>

                            <td><%= rs.getInt("PASSENGERS") %></td>

                            <td>
                                <span class="status <%= statusClass %>">
                                    <%= status %>
                                </span>
                            </td>

                            <td>
                                <% if ("PENDING".equals(status)) { %>

                                    <form class="action-form"
                                          action="${pageContext.request.contextPath}/AdminBookingActionServlet"
                                          method="post">

                                        <input type="hidden"
                                               name="bookingId"
                                               value="<%= bookingId %>">

                                        <button type="submit"
                                                name="action"
                                                value="approve"
                                                class="btn approve-btn"
                                                onclick="return confirm('Approve booking #<%= bookingId %>?');">
                                            ✓ Approve
                                        </button>

                                        <button type="submit"
                                                name="action"
                                                value="reject"
                                                class="btn reject-btn"
                                                onclick="return confirm('Reject booking #<%= bookingId %>?');">
                                            ✕ Reject
                                        </button>

                                    </form>

                                <% } else { %>

                                    <span class="processed">Processed</span>

                                <% } %>
                            </td>
                        </tr>

                    <%
                                }
                            }

                        } catch (SQLException e) {
                            application.log("Error loading admin flight bookings", e);
                    %>

                        <tr>
                            <td colspan="10" class="no-results">
                                Unable to load bookings. Please check the database connection.
                            </td>
                        </tr>

                    <%
                        }

                        if (!found) {
                    %>

                        <tr>
                            <td colspan="10" class="no-results">
                                No flight bookings found.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>
                </table>

            </div>

            <p id="noMatches" class="no-results" style="display:none;">
                No bookings match your search or selected filter.
            </p>

        </section>

        <footer class="footer">
            © 2026 WanderWise | Admin Flight Management
        </footer>

    </main>

</div>

<script>
    const searchInput = document.getElementById("searchInput");
    const statusFilter = document.getElementById("statusFilter");
    const table = document.getElementById("bookingTable");
    const noMatches = document.getElementById("noMatches");

    function filterBookings() {
        const searchText = searchInput.value.toLowerCase().trim();
        const selectedStatus = statusFilter.value;

        const rows = table.querySelectorAll("tbody tr");
        let visibleRows = 0;

        rows.forEach(function(row) {
            const rowText = row.innerText.toLowerCase();

            const statusBadge = row.querySelector(".status");
            const rowStatus = statusBadge
                ? statusBadge.innerText.toLowerCase().trim()
                : "";

            const matchesSearch = rowText.includes(searchText);

            const matchesStatus =
                selectedStatus === "all" ||
                rowStatus === selectedStatus;

            const show =
                matchesSearch &&
                matchesStatus &&
                row.querySelector(".status") !== null;

            row.style.display = show ? "" : "none";

            if (show) {
                visibleRows++;
            }
        });

        noMatches.style.display =
            visibleRows === 0 ? "block" : "none";
    }

    searchInput.addEventListener("input", filterBookings);
    statusFilter.addEventListener("change", filterBookings);
</script>

</body>
</html>