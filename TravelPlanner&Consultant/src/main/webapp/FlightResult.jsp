<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    Object id = request.getAttribute("bookingId");

    String passengerName = String.valueOf(request.getAttribute("passengerName"));
    String source = String.valueOf(request.getAttribute("source"));
    String destination = String.valueOf(request.getAttribute("destination"));
    String departureDate = String.valueOf(request.getAttribute("departureDate"));
    Object returnObj = request.getAttribute("returnDate");
    String returnDate = (returnObj == null) ? "" : returnObj.toString();
    String tripType = String.valueOf(request.getAttribute("tripType"));
    String passengers = String.valueOf(request.getAttribute("passengers"));

    if (id == null) {
        throw new ServletException("Booking ID was not received from FlightServlet.");
    }

    String bookingId = id.toString();

    String context = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Booking Result</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #dbeafe, #e0e7ff);
    margin: 0;
    padding: 0;
}

.container {
    width: 450px;
    max-width: 85%;
    margin: 70px auto;
    padding: 30px;
    background: white;
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.15);
    text-align: center;
}

h1 {
    color: #2563eb;
}

.details {
    text-align: left;
    line-height: 2;
    margin-top: 20px;
    overflow-wrap: anywhere;
}

.booking-id {
    background: #dcfce7;
    color: #166534;
    padding: 12px;
    border-radius: 8px;
    font-size: 18px;
    margin-top: 20px;
}

.btn {
    display: inline-block;
    margin: 15px 5px 0;
    padding: 12px 18px;
    background: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 7px;
}

.btn:hover {
    background: #1d4ed8;
}
</style>
</head>

<body>

<div class="container">

    <h1>✈️ Flight Request Submitted!</h1>

    <p>Your flight booking request has been recorded successfully.</p>

    <div class="booking-id">
        <b>Booking Reference: <%= bookingId %></b>
    </div>

    <div class="details">

        <b>Passenger Name:</b> <%= passengerName %><br>

        <b>From:</b> <%= source %><br>

        <b>To:</b> <%= destination %><br>

        <b>Departure Date:</b> <%= departureDate %><br>

        <b>Return Date:</b>
        <%= returnDate.isEmpty() ? "Not Applicable" : returnDate %><br>

        <b>Trip Type:</b> <%= tripType %><br>

        <b>Number of Passengers:</b> <%= passengers %><br>

    </div>

    <h3>Your request has been submitted for processing.</h3>

    <a class="btn"
       href="<%= context %>/FlightReceipt.jsp?bookingId=<%= java.net.URLEncoder.encode(bookingId, "UTF-8") %>&passengerName=<%= java.net.URLEncoder.encode(passengerName, "UTF-8") %>&source=<%= java.net.URLEncoder.encode(source, "UTF-8") %>&destination=<%= java.net.URLEncoder.encode(destination, "UTF-8") %>&departureDate=<%= java.net.URLEncoder.encode(departureDate, "UTF-8") %>&returnDate=<%= java.net.URLEncoder.encode(returnDate, "UTF-8") %>&tripType=<%= java.net.URLEncoder.encode(tripType, "UTF-8") %>&passengers=<%= java.net.URLEncoder.encode(passengers, "UTF-8") %>">
        🧾 View Receipt
    </a>

    <a class="btn" href="<%= context %>/FlightBooking.jsp">
        ✈️ Book Another Flight
    </a>

    <a class="btn" href="<%= context %>/index.jsp">
        🏠 Home
    </a>

</div>

</body>
</html>