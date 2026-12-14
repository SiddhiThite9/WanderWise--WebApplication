package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import Connection.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminBookingActionServlet")
public class AdminBookingActionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"admin".equalsIgnoreCase(
                String.valueOf(session.getAttribute("role")))) {

            response.sendRedirect(
                request.getContextPath() + "/loginform.html");
            return;
        }

        String bookingId = request.getParameter("bookingId");
        String action = request.getParameter("action");

        if (bookingId == null ||
            !bookingId.matches("\\d+") ||
            action == null ||
            !(action.equals("approve") || action.equals("reject"))) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid booking ID or action.");
            return;
        }

        String newStatus =
            action.equals("approve") ? "APPROVED" : "REJECTED";

        String sql =
            "UPDATE FLIGHT_BOOKINGS SET STATUS = ? " +
            "WHERE BOOKING_ID = ? AND UPPER(STATUS) = 'PENDING'";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, newStatus);
                ps.setInt(2, Integer.parseInt(bookingId));

                int updated = ps.executeUpdate();

                if (updated == 0) {
                    session.setAttribute(
                        "adminMessage",
                        "Booking was not updated. It may no longer be pending.");
                } else {
                    session.setAttribute(
                        "adminMessage",
                        "Booking #" + bookingId +
                        " has been " + newStatus.toLowerCase() + ".");
                }
            }

        } catch (SQLException e) {
            getServletContext().log(
                "Error updating flight booking status", e);

            session.setAttribute(
                "adminMessage",
                "Could not update the booking. Please check the server logs.");
        }

        response.sendRedirect(
            request.getContextPath() + "/AdminFlightBookings.jsp");
    }
}