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

@WebServlet("/TravelServlet")
public class TravelServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String destination = request.getParameter("destination");
        String travelType = request.getParameter("travelType");

        try {

            // Validate required text fields
            if (name == null || name.trim().isEmpty()
                    || destination == null || destination.trim().isEmpty()
                    || travelType == null || travelType.trim().isEmpty()) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Please enter all required travel details."
                );
                return;
            }

            // Read numeric form values
            int travellers = Integer.parseInt(
                request.getParameter("travellers"));

            int days = Integer.parseInt(
                request.getParameter("days"));

            double budget = Double.parseDouble(
                request.getParameter("budget"));

            // Validate numeric values
            if (travellers <= 0 || days <= 0 || budget <= 0) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Travellers, days, and budget must be greater than zero."
                );
                return;
            }

            // Calculate estimated travel cost
            double estimatedCost = travellers * days * 10000.0;

            // INSERT a new travel plan
            String sql =
                "INSERT INTO TRAVELPLANS " +
                "(USER_NAME, DESTINATION, TRAVELLERS, DAYS, " +
                "BUDGET, ESTIMATED_COST, TRAVEL_TYPE) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

            // Get the logged-in user's session
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("username") == null) {
                response.sendRedirect(
                    request.getContextPath() + "/loginform.html");
                return;
            }

            String loggedInUser =
                session.getAttribute("username").toString();

            // Save the plan in Oracle
            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    throw new ServletException(
                        "Could not connect to the Oracle database.");
                }

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, loggedInUser);
                    ps.setString(2, destination.trim());
                    ps.setInt(3, travellers);
                    ps.setInt(4, days);
                    ps.setDouble(5, budget);
                    ps.setDouble(6, estimatedCost);
                    ps.setString(7, travelType);

                    ps.executeUpdate();
                }
            }

            // Send details to the result page
            request.setAttribute("name", name.trim());
            request.setAttribute("destination", destination.trim());
            request.setAttribute("travellers", travellers);
            request.setAttribute("days", days);
            request.setAttribute("budget", budget);
            request.setAttribute("travelType", travelType);
            request.setAttribute("estimatedCost", estimatedCost);
            request.setAttribute("saved", true);

            request.getRequestDispatcher("/TravelResult.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Travellers, days, and budget must contain valid numbers."
            );

        } catch (SQLException e) {

            throw new ServletException(
                "Unable to save the travel plan.", e
            );
        }
    }
}