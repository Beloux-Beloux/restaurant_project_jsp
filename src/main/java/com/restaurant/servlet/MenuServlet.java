package com.restaurant.servlet;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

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
                menuDAO.delete(req.getParameter("idplat"));
                resp.sendRedirect("menu");
                return;
            }

            if ("edit".equals(action)) {
                Menu plat = menuDAO.findById(req.getParameter("idplat"));
                req.setAttribute("editPlat", plat);
                req.setAttribute("plats", menuDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/menu.jsp").forward(req, resp);
                return;
            }


            if (keyword != null && !keyword.isBlank()) {
                req.setAttribute("plats", menuDAO.searchByName(keyword));
                req.setAttribute("keyword", keyword);
            } else {
                req.setAttribute("plats", menuDAO.findAll());
            }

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
                menuDAO.create(m);
            } else if ("update".equals(action)) {
                menuDAO.update(m);
            }
            resp.sendRedirect("menu");
        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}
