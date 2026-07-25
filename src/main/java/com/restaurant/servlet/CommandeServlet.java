package com.restaurant.servlet;

import com.restaurant.dao.CommandeDAO;
import com.restaurant.dao.MenuDAO;
import com.restaurant.dao.TableDAO;
import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/commandes")
public class CommandeServlet extends HttpServlet {

    private final CommandeDAO commandeDAO = new CommandeDAO();
    private final MenuDAO menuDAO = new MenuDAO();
    private final TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                commandeDAO.delete(req.getParameter("idcom"));
                resp.sendRedirect("commandes");
                return;
            }

            if ("payer".equals(action)) {
                commandeDAO.payerEtLibererTable(req.getParameter("idcom"));
                resp.sendRedirect("commandes");
                return;
            }

            String dateDebutStr = req.getParameter("dateDebut");
            String dateFinStr = req.getParameter("dateFin");

            List<Commande> commandes;
            if (dateDebutStr != null && !dateDebutStr.isBlank()) {
                LocalDate debut = LocalDate.parse(dateDebutStr);
                LocalDate fin = (dateFinStr != null && !dateFinStr.isBlank())
                        ? LocalDate.parse(dateFinStr) : debut;

                commandes = commandeDAO.findByDateRange(
                        debut.atStartOfDay(),
                        fin.atTime(LocalTime.MAX)
                );
                req.setAttribute("dateDebut", dateDebutStr);
                req.setAttribute("dateFin", dateFinStr);
            } else {
                commandes = commandeDAO.findAll();
            }

            req.setAttribute("commandes", commandes);
            req.setAttribute("plats", menuDAO.findAll());
            req.setAttribute("tables", tableDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/commandes.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idcom = req.getParameter("idcom");
        String nomcli = req.getParameter("nomcli");
        String typecom = req.getParameter("typecom"); // SUR_TABLE ou A_EMPORTER
        String idtable = "SUR_TABLE".equals(typecom) ? req.getParameter("idtable") : null;

        String[] idplats = req.getParameterValues("idplat[]");
        String[] quantites = req.getParameterValues("quantite[]");

        Commande c = new Commande(idcom, nomcli, typecom, idtable, LocalDateTime.now());

        List<LigneCommande> lignes = new ArrayList<>();
        if (idplats != null) {
            for (int i = 0; i < idplats.length; i++) {
                if (idplats[i] == null || idplats[i].isBlank()) continue;
                int qte = Integer.parseInt(quantites[i]);
                if (qte <= 0) continue;
                lignes.add(new LigneCommande(idcom, idplats[i], null, 0, qte));
            }
        }
        c.setLignes(lignes);

        try {
            commandeDAO.create(c);
            resp.sendRedirect("commandes");

        } catch (CommandeDAO.TableOccupeeException e) {
            req.setAttribute("erreur", e.getMessage());
            try {
                req.setAttribute("commandes", commandeDAO.findAll());
                req.setAttribute("plats", menuDAO.findAll());
                req.setAttribute("tables", tableDAO.findAll());
            } catch (SQLException ex) {
                throw new ServletException("Erreur d'accès à la base de données", ex);
            }
            req.getRequestDispatcher("/WEB-INF/views/commandes.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}
