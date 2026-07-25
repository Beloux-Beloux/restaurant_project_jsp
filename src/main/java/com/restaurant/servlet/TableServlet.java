package com.restaurant.servlet;

import com.restaurant.dao.TableDAO;
import com.restaurant.model.TableRestaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/tables")
public class TableServlet extends HttpServlet {

    private final TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                tableDAO.delete(req.getParameter("idtable"));
                resp.sendRedirect("tables");
                return;
            }

            if ("edit".equals(action)) {
                TableRestaurant table = tableDAO.findById(req.getParameter("idtable"));
                req.setAttribute("editTable", table);
                req.setAttribute("tables", tableDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/tables.jsp").forward(req, resp);
                return;
            }
            req.setAttribute("tables", tableDAO.findAll());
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
                tableDAO.create(t);
            } else if ("update".equals(action)) {
                tableDAO.update(t);
            }

            resp.sendRedirect("tables");
        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}
