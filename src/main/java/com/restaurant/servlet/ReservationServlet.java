package com.restaurant.servlet;

import com.restaurant.dao.ReservationDAO;
import com.restaurant.dao.TableDAO;
import com.restaurant.model.Reservation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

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
                reservationDAO.delete(req.getParameter("idreserv"));
                resp.sendRedirect("reservations");
                return;
            }

            req.setAttribute("reservations", reservationDAO.findAll());
            req.setAttribute("tables", tableDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idreserv = req.getParameter("idreserv");
        String idtable = req.getParameter("idtable");
        String nomcli = req.getParameter("nomcli");
        String dateReserveStr = req.getParameter("dateReserve"); // format datetime-local : yyyy-MM-ddTHH:mm

        LocalDateTime dateReserve = LocalDateTime.parse(dateReserveStr);
        LocalDateTime dateDeReserv = LocalDateTime.now(); // date à laquelle la réservation est enregistrée

        Reservation r = new Reservation(idreserv, idtable, dateDeReserv, dateReserve, nomcli);

        try {
            reservationDAO.create(r);
            resp.sendRedirect("reservations");

        } catch (ReservationDAO.TableDejaReserveeException e) {
            req.setAttribute("erreur", e.getMessage());
            try {
                req.setAttribute("reservations", reservationDAO.findAll());
                req.setAttribute("tables", tableDAO.findAll());
            } catch (SQLException ex) {
                throw new ServletException("Erreur d'accès à la base de données", ex);
            }
            req.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }
    }
}
