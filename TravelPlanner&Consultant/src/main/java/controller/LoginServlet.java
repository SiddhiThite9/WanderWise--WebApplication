package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // ADMIN LOGIN
        if ("admin".equals(username) &&
            "admin123".equals(password)) {

            HttpSession session = request.getSession();

            session.setAttribute("username", username);
            session.setAttribute("role", "admin");

            response.sendRedirect(
                request.getContextPath() + "/AdminDashboard.jsp"
            );

        }

        // USER LOGIN
        else if ("user".equals(username) &&
                 "user123".equals(password)) {

            HttpSession session = request.getSession();

            session.setAttribute("username", username);
            session.setAttribute("role", "user");

            response.sendRedirect(
                request.getContextPath() + "/index.jsp"
            );

        }

        // INVALID LOGIN
        else {

            HttpSession session = request.getSession(false);

            if (session != null) {
                session.invalidate();
            }

            response.sendRedirect(
                request.getContextPath() + "/loginform.html?error=1"
            );
        }
    }
}