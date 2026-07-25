package com.restaurant.servlet;

import com.restaurant.dao.ReservationDAO;
import com.restaurant.dao.TableDAO;
import com.restaurant.model.Reservation;
import com.restaurant.util.Flasher;
import com.restaurant.util.IdGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/reservations")
public class ReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();
    private final TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                String id = req.getParameter("idreserv");
                reservationDAO.delete(id);
                Flasher.success(req, "Réservation " + id + " annulée.");
                resp.sendRedirect("reservations");
                return;
            }

            if ("edit".equals(action)) {
                Reservation reserv = reservationDAO.findById(req.getParameter("idreserv"));
                req.setAttribute("editReserv", reserv);
            }

            // Prochain ID
            if (!"edit".equals(action)) {
                try {
                    req.setAttribute("nextId", IdGenerator.nextReservationId());
                } catch (SQLException e) {
                    req.setAttribute("nextId", "R???");
                }
            }

            List<Reservation> reservations = reservationDAO.findAll();
            req.setAttribute("reservations", reservations);
            req.setAttribute("tables", tableDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String idreserv = req.getParameter("idreserv");
        String idtable = req.getParameter("idtable");
        String nomcli = req.getParameter("nomcli");
        String dateReserveStr = req.getParameter("dateReserve");

        try {
            LocalDateTime dateReserve = LocalDateTime.parse(dateReserveStr);
            LocalDateTime dateDeReserv = LocalDateTime.now();
            Reservation r = new Reservation(idreserv, idtable, dateDeReserv, dateReserve, nomcli);

            if ("create".equals(action)) {
                reservationDAO.create(r);
                Flasher.success(req, "Réservation " + idreserv + " enregistrée.");
            } else if ("update".equals(action)) {
                reservationDAO.delete(idreserv);
                r.setDateDeReserv(LocalDateTime.now());
                reservationDAO.create(r);
                Flasher.success(req, "Réservation " + idreserv + " mise à jour.");
            }

            resp.sendRedirect("reservations");

        } catch (ReservationDAO.TableDejaReserveeException e) {
            Flasher.error(req, e.getMessage());
            resp.sendRedirect("reservations");
        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}