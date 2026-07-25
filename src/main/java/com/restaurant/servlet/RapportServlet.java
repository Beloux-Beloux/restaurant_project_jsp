package com.restaurant.servlet;

import com.restaurant.dao.CommandeDAO;
import com.restaurant.dao.MenuDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet("/rapport")
public class RapportServlet extends HttpServlet {

    private final CommandeDAO commandeDAO = new CommandeDAO();
    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            long recetteTotale = commandeDAO.getRecetteTotale();
            Map<String, Long> recetteParMois = commandeDAO.getRecetteParMoisSur6Mois();
            List<Object[]> top10 = menuDAO.findTop10Vendus();

            req.setAttribute("recetteTotale", recetteTotale);
            req.setAttribute("moisLabels", String.join(",",
                    recetteParMois.keySet().stream().map(k -> "\"" + k + "\"").toArray(String[]::new)));
            req.setAttribute("moisValeurs", recetteParMois.values().toString()
                    .replace("[", "").replace("]", ""));
            req.setAttribute("top10", top10);

            req.getRequestDispatcher("/WEB-INF/views/rapport.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}
