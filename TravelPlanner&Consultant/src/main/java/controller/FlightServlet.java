package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;

import Connection.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/FlightServlet")
public class FlightServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/loginform.html");
            return;
        }

        String username = session.getAttribute("username").toString();

        String name = request.getParameter("passengerName");
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String departureDate = request.getParameter("departureDate");
        String returnDate = request.getParameter("returnDate");
        String tripType = request.getParameter("tripType");
        String passengersText = request.getParameter("passengers");

        try {

            // Validate required fields
            if (name == null || name.trim().isEmpty()
                    || source == null || source.trim().isEmpty()
                    || destination == null || destination.trim().isEmpty()
                    || departureDate == null || departureDate.isEmpty()
                    || passengersText == null || passengersText.trim().isEmpty()
                    || tripType == null || tripType.trim().isEmpty()) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Please complete all required fields."
                );
                return;
            }

            int passengers = Integer.parseInt(passengersText);

            if (passengers < 1 || passengers > 9) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Passengers must be between 1 and 9."
                );
                return;
            }

            Date departure = Date.valueOf(departureDate);
            Date returning = null;

            if ("Round Trip".equalsIgnoreCase(tripType)
                    || "RoundTrip".equalsIgnoreCase(tripType)) {

                if (returnDate == null || returnDate.isEmpty()) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Please select a return date."
                    );
                    return;
                }

                returning = Date.valueOf(returnDate);

                if (returning.before(departure)) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Return date cannot be before departure date."
                    );
                    return;
                }

            } else if (returnDate != null && !returnDate.isEmpty()) {
                returning = Date.valueOf(returnDate);
            }

            // SQL query to insert booking and retrieve generated BOOKING_ID
            String sql =
                "INSERT INTO FLIGHT_BOOKINGS "
                + "(USER_NAME, PASSENGER_NAME, SOURCE_CITY, DESTINATION_CITY, "
                + "DEPARTURE_DATE, RETURN_DATE, TRIP_TYPE, PASSENGERS, STATUS) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'PENDING')";

            int bookingId;

            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    throw new ServletException(
                        "Unable to connect to the Oracle database."
                    );
                }

                try (PreparedStatement ps = con.prepareStatement(
                        sql, new String[]{"BOOKING_ID"})) {

                    ps.setString(1, username);
                    ps.setString(2, name.trim());
                    ps.setString(3, source.trim());
                    ps.setString(4, destination.trim());
                    ps.setDate(5, departure);

                    if (returning == null) {
                        ps.setNull(6, java.sql.Types.DATE);
                    } else {
                        ps.setDate(6, returning);
                    }

                    ps.setString(7, tripType);
                    ps.setInt(8, passengers);

                    int rowsInserted = ps.executeUpdate();

                    if (rowsInserted == 0) {
                        throw new SQLException("Flight booking was not saved.");
                    }

                    // Retrieve the automatically generated BOOKING_ID
                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (rs.next()) {
                            bookingId = rs.getInt(1);
                        } else {
                            throw new SQLException(
                                "Booking saved, but BOOKING_ID could not be retrieved."
                            );
                        }
                    }
                }
            }

            // Pass booking details and generated ID to the result page
            request.setAttribute("bookingId", bookingId);
            request.setAttribute("passengerName", name.trim());
            request.setAttribute("source", source.trim());
            request.setAttribute("destination", destination.trim());
            request.setAttribute("departureDate", departureDate);
            request.setAttribute("returnDate", returnDate);
            request.setAttribute("tripType", tripType);
            request.setAttribute("passengers", passengers);

            request.getRequestDispatcher("/FlightResult.jsp")
                   .forward(request, response);

        } catch (IllegalArgumentException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Please enter valid passenger and date details."
            );

        } catch (SQLException e) {

            throw new ServletException(
                "Unable to save or retrieve the flight booking ID.", e
            );
        }
    }
}