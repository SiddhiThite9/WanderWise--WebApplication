<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
String bookingId = request.getParameter("bookingId");

if (bookingId == null || bookingId.trim().isEmpty()) {
    Object id = request.getAttribute("bookingId");
    bookingId = (id != null) ? id.toString() : "Not Available";
}
    String passengerName = request.getParameter("passengerName");
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");
    String departureDate = request.getParameter("departureDate");
    String returnDate = request.getParameter("returnDate");
    String tripType = request.getParameter("tripType");
    String passengers = request.getParameter("passengers");

    if (bookingId == null) bookingId = "Not Available";
    if (passengerName == null) passengerName = "Not Available";
    if (source == null) source = "Not Available";
    if (destination == null) destination = "Not Available";
    if (departureDate == null) departureDate = "Not Available";
    if (returnDate == null || returnDate.isEmpty()) returnDate = "Not Applicable";
    if (tripType == null) tripType = "Not Available";
    if (passengers == null) passengers = "Not Available";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Booking Receipt | WanderWise</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        padding: 30px 15px;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #e0f2fe, #f5f3ff);
        color: #243746;
    }

    .receipt {
        max-width: 750px;
        margin: 20px auto;
        background: white;
        border-radius: 18px;
        overflow: hidden;
        box-shadow: 0 12px 35px rgba(0, 0, 0, 0.12);
    }

    .receipt-header {
        background: linear-gradient(135deg, #123b63, #087e8b);
        color: white;
        text-align: center;
        padding: 35px 20px;
    }

    .receipt-header h1 {
        margin: 0 0 10px;
        font-size: 30px;
    }

    .receipt-header p {
        margin: 0;
        opacity: 0.9;
    }

    .success {
        margin: 25px auto 5px;
        text-align: center;
        color: #15803d;
        font-weight: bold;
        font-size: 18px;
    }

    .receipt-body {
        padding: 30px;
    }

    .booking-id {
        padding: 15px;
        margin-bottom: 25px;
        background: #ecfeff;
        border: 1px dashed #0891b2;
        border-radius: 10px;
        text-align: center;
    }

    .booking-id span {
        display: block;
        margin-bottom: 6px;
        color: #64748b;
        font-size: 13px;
    }

    .booking-id strong {
        color: #087e8b;
        font-size: 22px;
    }

    .route {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 25px;
        padding: 25px 20px;
        background: #f1f5f9;
        border-radius: 12px;
    }

    .city {
        flex: 1;
        text-align: center;
        overflow-wrap: anywhere;
    }

    .city strong {
        display: block;
        font-size: 20px;
        color: #123b63;
    }

    .city small {
        display: block;
        margin-top: 7px;
        color: #64748b;
    }

    .plane {
        font-size: 28px;
    }

    .details-title {
        margin-bottom: 15px;
        color: #123b63;
        border-bottom: 2px solid #e2e8f0;
        padding-bottom: 10px;
    }

    .details {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }

    .detail {
        padding: 15px;
        background: #f8fafc;
        border-radius: 9px;
        border: 1px solid #e2e8f0;
        overflow-wrap: anywhere;
    }

    .detail span {
        display: block;
        color: #64748b;
        font-size: 13px;
        margin-bottom: 7px;
    }

    .detail strong {
        color: #243746;
        font-size: 15px;
    }

    .footer {
        text-align: center;
        padding: 20px;
        background: #f8fafc;
        color: #64748b;
        border-top: 1px dashed #cbd5e1;
    }

    .buttons {
        text-align: center;
        margin: 25px auto;
    }

    .btn {
        display: inline-block;
        border: none;
        border-radius: 8px;
        padding: 13px 22px;
        margin: 5px;
        font-size: 15px;
        font-weight: bold;
        text-decoration: none;
        cursor: pointer;
    }

    .print-btn {
        background: #087e8b;
        color: white;
    }

    .home-btn {
        background: #123b63;
        color: white;
    }

    .btn:hover {
        opacity: 0.85;
    }

    @media (max-width: 550px) {
        .details {
            grid-template-columns: 1fr;
        }

        .route {
            padding: 20px 10px;
        }

        .city strong {
            font-size: 16px;
        }

        .receipt-body {
            padding: 20px;
        }
    }

    @media print {
        body {
            padding: 0;
            background: white;
        }

        .receipt {
            max-width: 100%;
            margin: 0;
            box-shadow: none;
            border: 1px solid #ddd;
        }

        .buttons {
            display: none;
        }

        .receipt-header {
            background: #123b63 !important;
            color: white !important;
            print-color-adjust: exact;
            -webkit-print-color-adjust: exact;
        }

        .route, .booking-id, .detail {
            print-color-adjust: exact;
            -webkit-print-color-adjust: exact;
        }
        .btn {
    display: inline-block;
    padding: 12px 20px;
    margin: 10px 5px;
    background: #087e8b;
    color: white;
    border: none;
    border-radius: 8px;
    text-decoration: none;
    cursor: pointer;
}

@media print {
    .btn {
        display: none;
    }
}
    }
</style>
</head>

<body>

<div class="receipt">

    <div class="receipt-header">
        <h1>✈ WanderWise</h1>
        <p>Flight Booking Receipt</p>
    </div>

    <div class="success">
        ✓ Flight Booking Details
    </div>

    <div class="receipt-body">

        <div class="booking-id">
            <span>BOOKING REFERENCE</span>
            <strong><%= bookingId %></strong>
        </div>

        <div class="route">
            <div class="city">
                <strong><%= source %></strong>
                <small>Departure City</small>
            </div>

            <div class="plane">✈</div>

            <div class="city">
                <strong><%= destination %></strong>
                <small>Destination City</small>
            </div>
        </div>

        <h3 class="details-title">Passenger & Flight Details</h3>

        <div class="details">

            <div class="detail">
                <span>Passenger Name</span>
                <strong><%= passengerName %></strong>
            </div>

            <div class="detail">
                <span>Trip Type</span>
                <strong><%= tripType %></strong>
            </div>

            <div class="detail">
                <span>Departure Date</span>
                <strong><%= departureDate %></strong>
            </div>

            <div class="detail">
                <span>Return Date</span>
                <strong><%= returnDate %></strong>
            </div>

            <div class="detail">
                <span>Number of Passengers</span>
                <strong><%= passengers %></strong>
            </div>

            <div class="detail">
                <span>Booking Status</span>
                <strong>Booked</strong>
            </div>

        </div>

    </div>

    <div class="footer">
        Thank you for choosing WanderWise!<br>
        Have a wonderful journey. ❤️
    </div>

</div>

<div class="buttons">
    <button class="btn print-btn" onclick="window.print()">
        🖨 Print Receipt
    </button>

    <a class="btn home-btn"
       href="<%= request.getContextPath() %>/index.jsp">
        ← Back to Home
    </a>
</div>

</body>
</html>