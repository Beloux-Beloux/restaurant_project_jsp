package com.restaurant.dao;

import com.restaurant.model.Reservation;
import com.restaurant.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    /**
     * Durée pendant laquelle une réservation bloque la table (en heures).
     * Ex : réservation à 19h00 -> la table est protégée de 19h00 à 21h00.
     */
    public static final int DUREE_RESERVATION_HEURES = 2;

    public static class TableDejaReserveeException extends Exception {
        public TableDejaReserveeException(String message) { super(message); }
    }

    public List<Reservation> findAll() throws SQLException {
        String sql = "SELECT idreserv, idtable, date_de_reserv, date_reserve, nomcli " +
                     "FROM reserver ORDER BY date_reserve";
        List<Reservation> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(map(rs));
            }
        }
        return result;
    }

    public Reservation findById(String idreserv) throws SQLException {
        String sql = "SELECT idreserv, idtable, date_de_reserv, date_reserve, nomcli " +
                     "FROM reserver WHERE idreserv = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idreserv);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        }
    }

    /**
     * Crée une réservation, en vérifiant qu'aucune autre réservation ne
     * chevauche le même créneau pour la même table.
     */
    public void create(Reservation r) throws SQLException, TableDejaReserveeException {
        try (Connection conn = DBConnection.getConnection()) {

            String checkSql = """
                SELECT 1 FROM reserver
                WHERE idtable = ?
                AND date_reserve < ?
                AND (date_reserve + (? * INTERVAL '1 hour')) > ?
                """;
            LocalDateTime finCreneau = r.getDateReserve().plusHours(DUREE_RESERVATION_HEURES);

            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, r.getIdtable());
                ps.setTimestamp(2, Timestamp.valueOf(finCreneau));
                ps.setInt(3, DUREE_RESERVATION_HEURES);
                ps.setTimestamp(4, Timestamp.valueOf(r.getDateReserve()));

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        throw new TableDejaReserveeException(
                                "La table " + r.getIdtable() + " est déjà réservée sur ce créneau.");
                    }
                }
            }

            String insertSql = "INSERT INTO reserver (idreserv, idtable, date_de_reserv, date_reserve, nomcli) " +
                                "VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, r.getIdreserv());
                ps.setString(2, r.getIdtable());
                ps.setTimestamp(3, Timestamp.valueOf(r.getDateDeReserv()));
                ps.setTimestamp(4, Timestamp.valueOf(r.getDateReserve()));
                ps.setString(5, r.getNomcli());
                ps.executeUpdate();
            }
        }
    }

    public void delete(String idreserv) throws SQLException {
        String sql = "DELETE FROM reserver WHERE idreserv = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idreserv);
            ps.executeUpdate();
        }
    }

    /**
     * Indique si la table est couverte par une réservation active à l'instant donné.
     * Utilisé par CommandeDAO pour empêcher un client "sur place" de prendre
     * une table réservée pendant le créneau de réservation.
     */
    public boolean estReserveeA(String idtable, LocalDateTime instant) throws SQLException {
        String sql = """
            SELECT 1 FROM reserver
            WHERE idtable = ?
            AND date_reserve <= ?
            AND (date_reserve + (? * INTERVAL '1 hour')) > ?
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idtable);
            ps.setTimestamp(2, Timestamp.valueOf(instant));
            ps.setInt(3, DUREE_RESERVATION_HEURES);
            ps.setTimestamp(4, Timestamp.valueOf(instant));

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    private Reservation map(ResultSet rs) throws SQLException {
        Timestamp dateDeReserv = rs.getTimestamp("date_de_reserv");
        Timestamp dateReserve = rs.getTimestamp("date_reserve");
        return new Reservation(
                rs.getString("idreserv"),
                rs.getString("idtable"),
                dateDeReserv != null ? dateDeReserv.toLocalDateTime() : null,
                dateReserve != null ? dateReserve.toLocalDateTime() : null,
                rs.getString("nomcli")
        );
    }
}
