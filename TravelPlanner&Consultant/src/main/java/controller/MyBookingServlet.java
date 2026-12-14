package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import Connection.DBConnection;

@WebServlet("/MyBookingServlet")
public class MyBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(
                request.getContextPath() + "/loginform.html"
            );
            return;
        }

        String username = session.getAttribute("username").toString();

        ArrayList<Map<String, Object>> flights = new ArrayList<>();
        ArrayList<Map<String, Object>> travels = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new ServletException(
                    "Could not connect to the Oracle database."
                );
            }

            // ==========================================
            // 1. FETCH FLIGHT BOOKINGS FOR THIS USER
            // ==========================================

            String flightSql =
                "SELECT BOOKING_ID, PASSENGER_NAME, SOURCE_CITY, " +
                "DESTINATION_CITY, DEPARTURE_DATE, RETURN_DATE, " +
                "TRIP_TYPE, PASSENGERS, BOOKING_DATE, STATUS " +
                "FROM FLIGHT_BOOKINGS " +
                "WHERE LOWER(USER_NAME) = LOWER(?) " +
                "ORDER BY BOOKING_DATE DESC";

            try (PreparedStatement ps = con.prepareStatement(flightSql)) {

                ps.setString(1, username);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        Map<String, Object> flight = new HashMap<>();

                        flight.put("id", rs.getInt("BOOKING_ID"));
                        flight.put("name", rs.getString("PASSENGER_NAME"));
                        flight.put("source", rs.getString("SOURCE_CITY"));
                        flight.put("destination",
                                   rs.getString("DESTINATION_CITY"));
                        flight.put("departure",
                                   rs.getDate("DEPARTURE_DATE"));
                        flight.put("returnDate",
                                   rs.getDate("RETURN_DATE"));
                        flight.put("passengers",
                                   rs.getInt("PASSENGERS"));
                        flight.put("status", rs.getString("STATUS"));

                        flights.add(flight);
                    }
                }
            }

            // ==========================================
            // 2. FETCH TRAVEL PLANS FOR THIS USER
            // ==========================================

            String travelSql =
                "SELECT PLAN_ID, USER_NAME, DESTINATION, TRAVELLERS, " +
                "DAYS, BUDGET, ESTIMATED_COST, TRAVEL_TYPE, CREATED_AT " +
                "FROM TRAVELPLANS " +
                "WHERE LOWER(USER_NAME) = LOWER(?) " +
                "ORDER BY CREATED_AT DESC";

            try (PreparedStatement ps = con.prepareStatement(travelSql)) {

                ps.setString(1, username);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        Map<String, Object> travel = new HashMap<>();

                        travel.put("id", rs.getInt("PLAN_ID"));
                        travel.put("destination",
                                   rs.getString("DESTINATION"));
                        travel.put("travellers",
                                   rs.getInt("TRAVELLERS"));
                        travel.put("days",
                                   rs.getInt("DAYS"));
                        travel.put("budget",
                                   rs.getBigDecimal("BUDGET"));
                        travel.put("estimatedCost",
                                   rs.getBigDecimal("ESTIMATED_COST"));
                        travel.put("travelType",
                                   rs.getString("TRAVEL_TYPE"));

                        travels.add(travel);
                    }
                }
            }

            // ==========================================
            // 3. SEND DATA TO THE JSP PAGE
            // ==========================================

            request.setAttribute("flights", flights);
            request.setAttribute("travels", travels);

            request.getRequestDispatcher("/MyBookings.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            getServletContext().log(
                "Error loading user bookings for " + username, e
            );

            throw new ServletException(
                "Unable to load bookings. Check the Eclipse console.", e
            );
        }
    }
}