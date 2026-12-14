<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Booking | Travel Planner</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #dff6ff, #e8ddff);
        min-height: 100vh;
        padding: 35px 15px;
    }

    .container {
        max-width: 700px;
        margin: auto;
        background: white;
        padding: 35px;
        border-radius: 18px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.12);
    }

    h1 {
        text-align: center;
        color: #176b87;
        margin-bottom: 10px;
    }

    .subtitle {
        text-align: center;
        color: #666;
        margin-bottom: 30px;
    }

    label {
        display: block;
        margin-top: 17px;
        font-weight: bold;
        color: #333;
    }

    input, select {
        width: 100%;
        padding: 12px;
        margin-top: 8px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
    }

    input:focus, select:focus {
        outline: none;
        border-color: #176b87;
    }

    button {
        width: 100%;
        margin-top: 28px;
        padding: 14px;
        background: #176b87;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
    }

    button:hover {
        background: #104e63;
    }

    .back {
        display: block;
        text-align: center;
        margin-top: 22px;
        color: #176b87;
        text-decoration: none;
    }

    .note {
        background: #eef8ff;
        padding: 12px;
        border-radius: 8px;
        color: #345;
        font-size: 13px;
        margin-top: 20px;
        line-height: 1.5;
    }
</style>
</head>

<body>

<div class="container">

    <h1>✈️ Flight Booking</h1>

    <p class="subtitle">
        Plan your journey with our Travel Planner!
    </p>

    <form action="FlightServlet" method="post">

        <label>Passenger Name</label>
        <input type="text" name="passengerName"
               placeholder="Enter your full name" required>

        <label>Departure City</label>
        <input type="text" name="source"
               placeholder="e.g. Pune" required>

        <label>Destination City</label>
        <input type="text" name="destination"
               placeholder="e.g. Delhi" required>

        <label>Departure Date</label>
        <input type="date" name="departureDate" required>

        <label>Return Date</label>
        <input type="date" name="returnDate">

        <label>Trip Type</label>
        <select name="tripType" required>
            <option value="One Way">One Way</option>
            <option value="Round Trip">Round Trip</option>
        </select>

        <label>Number of Passengers</label>
        <input type="number" name="passengers"
               min="1" max="9" value="1" required>

        <button type="submit">Book Flight ✈️</button>
        

    </form>

    <div class="note">
        <strong>Note:</strong> This form collects your flight preferences.
        Live flight availability, prices, and ticket booking require
        integration with an external flight service.
    </div>

    <a class="back" href="index.jsp">
        ← Back to Home
    </a>

</div>

</body>
</html>