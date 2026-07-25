package com.restaurant.servlet;

import com.restaurant.dao.TableDAO;
import com.restaurant.model.TableRestaurant;
import com.restaurant.util.Flasher;
import com.restaurant.util.IdGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/tables")
public class TableServlet extends HttpServlet {

    private final TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                String id = req.getParameter("idtable");
                tableDAO.delete(id);
                Flasher.success(req, "Table " + id + " supprimée avec succès.");
                resp.sendRedirect("tables");
                return;
            }

            if ("edit".equals(action)) {
                TableRestaurant table = tableDAO.findById(req.getParameter("idtable"));
                req.setAttribute("editTable", table);
            }

            // Génération auto du prochain ID si pas d'édition
            if (!"edit".equals(action)) {
                try {
                    req.setAttribute("nextId", IdGenerator.nextTableId());
                } catch (SQLException e) {
                    req.setAttribute("nextId", "T???");
                }
            }

            List<TableRestaurant> tables = tableDAO.findAll();
            req.setAttribute("tables", tables);
            req.getRequestDispatcher("/WEB-INF/views/tables.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String idtable = req.getParameter("idtable");
        String designation = req.getParameter("designation");
        boolean occupation = "on".equals(req.getParameter("occupation"));

        try {
            TableRestaurant t = new TableRestaurant(idtable, designation, occupation);

            if ("create".equals(action)) {
                if (tableDAO.findById(idtable) != null) {
                    Flasher.error(req, "Une table avec l'ID " + idtable + " existe déjà.");
                    resp.sendRedirect("tables");
                    return;
                }
                tableDAO.create(t);
                Flasher.success(req, "Table " + idtable + " créée avec succès.");
            } else if ("update".equals(action)) {
                tableDAO.update(t);
                Flasher.success(req, "Table " + idtable + " mise à jour.");
            }

            resp.sendRedirect("tables");

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}