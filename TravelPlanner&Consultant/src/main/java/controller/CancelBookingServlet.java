package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import Connection.DBConnection;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(
                request.getContextPath() + "/loginform.html");
            return;
        }

        String bookingId = request.getParameter("bookingId");

        try {
            int id = Integer.parseInt(bookingId);

            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    throw new ServletException(
                        "Database connection failed.");
                }

                String sql =
                    "UPDATE FLIGHT_BOOKINGS " +
                    "SET STATUS = 'CANCELLED' " +
                    "WHERE BOOKING_ID = ? " +
                    "AND STATUS = 'PENDING'";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setInt(1, id);

                    int rows = ps.executeUpdate();

                    if (rows > 0) {
                        session.setAttribute(
                            "cancelMessage",
                            "Booking cancelled successfully!");
                    } else {
                        session.setAttribute(
                            "cancelMessage",
                            "Booking not found or already cancelled.");
                    }
                }
            }

            response.sendRedirect(
                request.getContextPath() + "/MyBookingServlet");

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid booking ID.");
        } catch (Exception e) {
            throw new ServletException(
                "Unable to cancel booking.", e);
        }
    }
}