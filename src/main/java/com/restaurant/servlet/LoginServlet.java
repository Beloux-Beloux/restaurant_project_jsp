package com.restaurant.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Page de login simple.
 * Identifiants configurés via variables d'environnement :
 *   AUTH_USER (défaut: admin)
 *   AUTH_PASSWORD (défaut: admin123)
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final String DEFAULT_USER = "admin";
    private static final String DEFAULT_PASS = "admin123";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        req.setAttribute("error", null);
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        String expectedUser = System.getenv().getOrDefault("AUTH_USER", DEFAULT_USER);
        String expectedPass = System.getenv().getOrDefault("AUTH_PASSWORD", DEFAULT_PASS);

        if (expectedUser.equals(username) && expectedPass.equals(password)) {
            HttpSession session = req.getSession(true);
            session.setAttribute("user", username);
            session.setMaxInactiveInterval(8 * 60 * 60); // 8h
            resp.sendRedirect(req.getContextPath() + "/");
        } else {
            req.setAttribute("error", "Identifiants incorrects");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }
}