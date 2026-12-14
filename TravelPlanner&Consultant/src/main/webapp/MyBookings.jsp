<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List,java.util.Map"%>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(
            request.getContextPath() + "/loginform.html");
        return;
    }

    List<Map<String, Object>> flights =
        (List<Map<String, Object>>) request.getAttribute("flights");

    List<Map<String, Object>> travels =
        (List<Map<String, Object>>) request.getAttribute("travels");

    String cancelMessage =
        (String) session.getAttribute("cancelMessage");

    session.removeAttribute("cancelMessage");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>My Bookings | WanderWise</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f2f6fa;
        color: #243746;
    }

    header {
        background: #17324d;
        color: white;
        padding: 25px 7%;
    }

    .container {
        width: 86%;
        margin: 30px auto;
    }

    .section {
        background: white;
        padding: 25px;
        margin-bottom: 25px;
        border-radius: 14px;
        box-shadow: 0 5px 20px #00000010;
        overflow-x: auto;
    }

    h2 {
        color: #087e8b;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 750px;
    }

    th, td {
        padding: 13px;
        text-align: left;
        border-bottom: 1px solid #e2e8f0;
    }

    th {
        background: #e5f4f6;
    }

    .back {
        display: inline-block;
        padding: 12px 20px;
        background: #087e8b;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        margin-bottom: 20px;
    }

    .back:hover {
        background: #06636d;
    }

    .empty {
        color: #687985;
    }

    .cancel-btn {
        background: #e63946;
        color: white;
        border: none;
        padding: 9px 14px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: bold;
        white-space: nowrap;
    }

    .cancel-btn:hover {
        background: #c1121f;
    }

    .status-pending {
        color: #d97706;
        font-weight: bold;
    }

    .status-cancelled {
        color: #dc2626;
        font-weight: bold;
    }

    .message {
        background: #d1fae5;
        color: #065f46;
        padding: 14px;
        border-radius: 8px;
        margin-bottom: 20px;
    }

    .action-form {
        margin: 0;
    }
</style>

</head>

<body>

<header>
    <h1>📋 My Bookings</h1>
    <p>View your flight bookings and travel plans.</p>
</header>

<div class="container">

    <a class="back"
       href="${pageContext.request.contextPath}/index.jsp">
        ← Back to Home
    </a>

    <% if (cancelMessage != null) { %>
        <div class="message">
            <%= cancelMessage %>
        </div>
    <% } %>

    <!-- FLIGHT BOOKINGS SECTION -->

    <div class="section">

        <h2>✈️ Flight Bookings</h2>

        <% if (flights == null || flights.isEmpty()) { %>

            <p class="empty">No flight bookings found.</p>

        <% } else { %>

        <table>

            <tr>
                <th>Booking ID</th>
                <th>Passenger</th>
                <th>Source</th>
                <th>Destination</th>
                <th>Departure</th>
                <th>Return</th>
                <th>Passengers</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            <% for (Map<String, Object> f : flights) { %>

            <tr>

                <td>#<%= f.get("id") %></td>

                <td><%= f.get("name") %></td>

                <td><%= f.get("source") %></td>

                <td><%= f.get("destination") %></td>

                <td><%= f.get("departure") %></td>

                <td>
                    <%= f.get("returnDate") == null
                        ? "—" : f.get("returnDate") %>
                </td>

                <td><%= f.get("passengers") %></td>

                <td>
                    <% if ("CANCELLED".equalsIgnoreCase(
                            String.valueOf(f.get("status")))) { %>

                        <span class="status-cancelled">
                            CANCELLED
                        </span>

                    <% } else { %>

                        <span class="status-pending">
                            <%= f.get("status") == null
                                ? "PENDING" : f.get("status") %>
                        </span>

                    <% } %>
                </td>

                <td>

                    <% if ("PENDING".equalsIgnoreCase(
                            String.valueOf(f.get("status")))) { %>

                        <form class="action-form"
                              action="${pageContext.request.contextPath}/CancelBookingServlet"
                              method="post"
                              onsubmit="return confirm('Are you sure you want to cancel this booking?');">

                            <input type="hidden"
                                   name="bookingId"
                                   value="<%= f.get("id") %>">

                            <button type="submit"
                                    class="cancel-btn">
                                Cancel Booking
                            </button>

                        </form>

                    <% } else { %>

                        <span>—</span>

                    <% } %>

                </td>

            </tr>

            <% } %>

        </table>

        <% } %>

    </div>


    <!-- TRAVEL PLANS SECTION -->

    <div class="section">

        <h2>🌍 Travel Plans</h2>

        <% if (travels == null || travels.isEmpty()) { %>

            <p class="empty">No travel plans found.</p>

        <% } else { %>

        <table>

            <tr>
                <th>Plan ID</th>
                <th>Destination</th>
                <th>Travellers</th>
                <th>Duration</th>
                <th>Budget</th>
                <th>Estimated Cost</th>
                <th>Travel Type</th>
            </tr>

            <% for (Map<String, Object> t : travels) { %>

            <tr>

                <td>#<%= t.get("id") %></td>

                <td><%= t.get("destination") %></td>

                <td><%= t.get("travellers") %></td>

                <td><%= t.get("days") %> days</td>

                <td>
                    ₹<%= t.get("budget") %>
                </td>

                <td>
                    ₹<%= t.get("estimatedCost") %>
                </td>

                <td>
                    <%= t.get("travelType") %>
                </td>

            </tr>

            <% } %>

        </table>

        <% } %>

    </div>

</div>

</body>
</html>