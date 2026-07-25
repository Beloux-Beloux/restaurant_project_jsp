package com.restaurant.servlet;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.Menu;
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

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String keyword = req.getParameter("keyword");

        try {
            if ("delete".equals(action)) {
                String id = req.getParameter("idplat");
                menuDAO.delete(id);
                Flasher.success(req, "Plat " + id + " supprimé.");
                resp.sendRedirect("menu");
                return;
            }

            if ("edit".equals(action)) {
                Menu plat = menuDAO.findById(req.getParameter("idplat"));
                req.setAttribute("editPlat", plat);
            }

            // Prochain ID
            if (!"edit".equals(action)) {
                try {
                    req.setAttribute("nextId", IdGenerator.nextMenuId());
                } catch (SQLException e) {
                    req.setAttribute("nextId", "P???");
                }
            }

            List<Menu> plats;
            if (keyword != null && !keyword.isBlank()) {
                plats = menuDAO.searchByName(keyword);
                req.setAttribute("keyword", keyword);
            } else {
                plats = menuDAO.findAll();
            }

            req.setAttribute("plats", plats);
            req.getRequestDispatcher("/WEB-INF/views/menu.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String idplat = req.getParameter("idplat");
        String nomplat = req.getParameter("nomplat");
        int pu = Integer.parseInt(req.getParameter("pu"));

        try {
            Menu m = new Menu(idplat, nomplat, pu);

            if ("create".equals(action)) {
                if (menuDAO.findById(idplat) != null) {
                    Flasher.error(req, "Un plat avec l'ID " + idplat + " existe déjà.");
                    resp.sendRedirect("menu");
                    return;
                }
                menuDAO.create(m);
                Flasher.success(req, "Plat " + idplat + " créé.");
            } else if ("update".equals(action)) {
                menuDAO.update(m);
                Flasher.success(req, "Plat " + idplat + " mis à jour.");
            }

            resp.sendRedirect("menu");

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}